-- Set 3: Recharge procedure and functions.
CREATE OR ALTER PROCEDURE dbo.usp_Recharge
    @SubscriberID INT,
    @PlanID INT,
    @Amount DECIMAL(10,2),
    @NewBalance DECIMAL(10,2) OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;
    BEGIN TRY
        IF @Amount<=0 THROW 50201,'Recharge amount must be positive.',1;
        BEGIN TRANSACTION;
        DECLARE @PlanAmount DECIMAL(10,2), @ValidityDays INT, @OldBalance DECIMAL(10,2);
        SELECT @PlanAmount=RechargeAmount,@ValidityDays=ValidityDays
        FROM dbo.RechargePlans WHERE PlanID=@PlanID;
        IF @PlanAmount IS NULL THROW 50202,'Invalid recharge plan.',1;
        IF @Amount<>@PlanAmount THROW 50203,'Amount does not match the selected plan.',1;

        SELECT @OldBalance=Balance FROM dbo.Subscribers WITH (UPDLOCK,HOLDLOCK)
        WHERE SubscriberID=@SubscriberID AND SubscriberType='Prepaid';
        IF @OldBalance IS NULL THROW 50204,'Prepaid subscriber not found.',1;

        SET @NewBalance=@OldBalance+@Amount;
        UPDATE dbo.Subscribers
        SET Balance=@NewBalance,
            ValidityEndDate=CASE WHEN ValidityEndDate>CAST(GETDATE() AS DATE)
                                 THEN DATEADD(DAY,@ValidityDays,ValidityEndDate)
                                 ELSE DATEADD(DAY,@ValidityDays,CAST(GETDATE() AS DATE)) END
        WHERE SubscriberID=@SubscriberID;

        INSERT INTO dbo.RechargeHistory(SubscriberID,PlanID,Amount,NewBalance)
        VALUES (@SubscriberID,@PlanID,@Amount,@NewBalance);
        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        IF XACT_STATE()<>0 ROLLBACK TRANSACTION;
        THROW;
    END CATCH
END;
GO

CREATE OR ALTER FUNCTION dbo.fn_ValidityDaysLeft(@SubscriberID INT)
RETURNS INT
AS
BEGIN
    DECLARE @Days INT;
    SELECT @Days=DATEDIFF(DAY,CAST(GETDATE() AS DATE),ValidityEndDate)
    FROM dbo.Subscribers WHERE SubscriberID=@SubscriberID;
    RETURN CASE WHEN @Days IS NULL OR @Days<0 THEN 0 ELSE @Days END;
END;
GO

CREATE OR ALTER FUNCTION dbo.fn_LastFiveRecharges(@SubscriberID INT)
RETURNS TABLE
AS
RETURN
(
    SELECT TOP (5) RechargeID,SubscriberID,PlanID,Amount,RechargeDate,NewBalance
    FROM dbo.RechargeHistory
    WHERE SubscriberID=@SubscriberID
    ORDER BY RechargeDate DESC,RechargeID DESC
);
GO

DECLARE @Balance DECIMAL(10,2);
EXEC dbo.usp_Recharge @SubscriberID=301,@PlanID=1,@Amount=99,@NewBalance=@Balance OUTPUT;
SELECT @Balance AS NewBalance, dbo.fn_ValidityDaysLeft(301) AS ValidityDaysLeft;
SELECT * FROM dbo.fn_LastFiveRecharges(301);
GO
