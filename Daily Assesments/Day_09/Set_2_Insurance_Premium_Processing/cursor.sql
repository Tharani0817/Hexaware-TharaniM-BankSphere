-- Set 2: Mark policies with past-due premiums as Lapsed and log each update.
CREATE OR ALTER PROCEDURE dbo.usp_LapsePolicies_Cursor
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @PolicyID INT, @OldStatus VARCHAR(20);
    DECLARE policy_cursor CURSOR LOCAL FAST_FORWARD FOR
        SELECT PolicyID,PolicyStatus FROM dbo.Policies
        WHERE DueDate < CAST(GETDATE() AS DATE) AND PolicyStatus <> 'Lapsed';
    OPEN policy_cursor;
    FETCH NEXT FROM policy_cursor INTO @PolicyID,@OldStatus;
    WHILE @@FETCH_STATUS=0
    BEGIN
        UPDATE dbo.Policies SET PolicyStatus='Lapsed' WHERE PolicyID=@PolicyID;
        INSERT INTO dbo.PolicyStatusLog(PolicyID,OldStatus,NewStatus)
        VALUES (@PolicyID,@OldStatus,'Lapsed');
        FETCH NEXT FROM policy_cursor INTO @PolicyID,@OldStatus;
    END
    CLOSE policy_cursor;
    DEALLOCATE policy_cursor;
END;
GO
EXEC dbo.usp_LapsePolicies_Cursor;
GO

-- Set-based equivalent; OUTPUT captures every changed row for the audit log.
UPDATE dbo.Policies
SET PolicyStatus='Lapsed'
OUTPUT inserted.PolicyID,deleted.PolicyStatus,inserted.PolicyStatus
INTO dbo.PolicyStatusLog(PolicyID,OldStatus,NewStatus)
WHERE DueDate < CAST(GETDATE() AS DATE) AND PolicyStatus <> 'Lapsed';
GO
SELECT * FROM dbo.PolicyStatusLog ORDER BY LogID;
GO
