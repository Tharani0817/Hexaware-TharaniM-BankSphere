-- Set 3: Cursor-based notification insertion.
CREATE OR ALTER PROCEDURE dbo.usp_CreateLowBalanceNotifications_Cursor
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @SubscriberID INT;
    DECLARE subscriber_cursor CURSOR LOCAL FAST_FORWARD FOR
        SELECT SubscriberID FROM dbo.Subscribers
        WHERE SubscriberType='Prepaid' AND Balance<50;
    OPEN subscriber_cursor;
    FETCH NEXT FROM subscriber_cursor INTO @SubscriberID;
    WHILE @@FETCH_STATUS=0
    BEGIN
        IF NOT EXISTS (SELECT 1 FROM dbo.SubscriberNotifications
                       WHERE SubscriberID=@SubscriberID AND IsRead=0
                         AND Message='Your prepaid balance is below 50.')
            INSERT INTO dbo.SubscriberNotifications(SubscriberID,Message)
            VALUES (@SubscriberID,'Your prepaid balance is below 50.');
        FETCH NEXT FROM subscriber_cursor INTO @SubscriberID;
    END
    CLOSE subscriber_cursor;
    DEALLOCATE subscriber_cursor;
END;
GO
EXEC dbo.usp_CreateLowBalanceNotifications_Cursor;
GO

-- Set-based equivalent. Compare elapsed time by running each approach separately
-- against the same volume of sample data (avoid duplicate unread messages).
DECLARE @StartTime DATETIME2=SYSDATETIME();
INSERT INTO dbo.SubscriberNotifications(SubscriberID,Message)
SELECT s.SubscriberID,'Your prepaid balance is below 50.'
FROM dbo.Subscribers s
WHERE s.SubscriberType='Prepaid' AND s.Balance<50
  AND NOT EXISTS (
      SELECT 1 FROM dbo.SubscriberNotifications n
      WHERE n.SubscriberID=s.SubscriberID AND n.IsRead=0
        AND n.Message='Your prepaid balance is below 50.'
  );
SELECT DATEDIFF(MILLISECOND,@StartTime,SYSDATETIME()) AS SetBasedExecutionMilliseconds;
GO
SELECT * FROM dbo.SubscriberNotifications ORDER BY NotificationID;
GO
