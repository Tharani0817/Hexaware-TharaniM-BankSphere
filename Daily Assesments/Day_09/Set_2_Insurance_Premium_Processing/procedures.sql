-- Set 2: Renewal procedure with validation, premium recalculation and audit
CREATE OR ALTER PROCEDURE dbo.usp_RenewPolicy
    @PolicyID INT
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;
    BEGIN TRY
        BEGIN TRANSACTION;
        DECLARE @Status VARCHAR(20), @Pending BIT, @OldDue DATE,
                @OldPremium DECIMAL(10,2), @NewPremium DECIMAL(10,2);

        SELECT @Status=PolicyStatus, @Pending=PendingClaim,
               @OldDue=DueDate, @OldPremium=BasePremium
        FROM dbo.Policies WITH (UPDLOCK,HOLDLOCK) WHERE PolicyID=@PolicyID;

        IF @Status IS NULL THROW 50101,'Policy does not exist.',1;
        IF @Status <> 'Active' THROW 50102,'Only active policies can be renewed.',1;
        IF @Pending=1 THROW 50103,'Policy has a pending claim and cannot be renewed.',1;

        SET @NewPremium = @OldPremium * CASE
            WHEN (SELECT NoClaimYears FROM dbo.Policies WHERE PolicyID=@PolicyID) >= 3 THEN 0.90
            ELSE 1.00 END;

        UPDATE dbo.Policies
        SET BasePremium=@NewPremium, DueDate=DATEADD(YEAR,1,DueDate)
        WHERE PolicyID=@PolicyID;

        INSERT INTO dbo.PolicyRenewalAudit(PolicyID,OldDueDate,NewDueDate,OldPremium,NewPremium)
        SELECT PolicyID,@OldDue,DueDate,@OldPremium,BasePremium
        FROM dbo.Policies WHERE PolicyID=@PolicyID;

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        IF XACT_STATE()<>0 ROLLBACK TRANSACTION;
        THROW;
    END CATCH
END;
GO

CREATE OR ALTER FUNCTION dbo.fn_PremiumWithNoClaimDiscount
(@BasePremium DECIMAL(10,2), @NoClaimYears INT)
RETURNS DECIMAL(10,2)
AS
BEGIN
    DECLARE @DiscountRate DECIMAL(4,2) =
        CASE WHEN @NoClaimYears >= 3 THEN 0.10 ELSE 0.00 END;
    RETURN @BasePremium * (1-@DiscountRate);
END;
GO

CREATE OR ALTER FUNCTION dbo.fn_AgentRenewalQuotes(@AgentID INT)
RETURNS TABLE
AS
RETURN
(
    SELECT PolicyID, CustomerID, AgentID, DueDate, BasePremium,
           dbo.fn_PremiumWithNoClaimDiscount(BasePremium,NoClaimYears) AS RenewalQuote
    FROM dbo.Policies
    WHERE AgentID=@AgentID AND PolicyStatus='Active' AND PendingClaim=0
);
GO

SELECT dbo.fn_PremiumWithNoClaimDiscount(12000,3) AS SampleDiscountedPremium;
SELECT * FROM dbo.fn_AgentRenewalQuotes(501);
EXEC dbo.usp_RenewPolicy @PolicyID=201;
SELECT * FROM dbo.PolicyRenewalAudit;
GO
