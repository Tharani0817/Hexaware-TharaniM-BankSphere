-- Set 1: Cursor and set-based equivalent
CREATE OR ALTER PROCEDURE dbo.usp_FollowUpOldPendingOrders_Cursor
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @OrderID INT;
    DECLARE order_cursor CURSOR LOCAL FAST_FORWARD FOR
        SELECT OrderID FROM dbo.Orders
        WHERE OrderStatus='Pending' AND OrderDate < DATEADD(DAY,-3,CAST(GETDATE() AS DATE));
    OPEN order_cursor;
    FETCH NEXT FROM order_cursor INTO @OrderID;
    WHILE @@FETCH_STATUS=0
    BEGIN
        IF NOT EXISTS (SELECT 1 FROM dbo.OrderFollowUps WHERE OrderID=@OrderID
                       AND Note='Pending order older than three days')
            INSERT INTO dbo.OrderFollowUps(OrderID,Note)
            VALUES (@OrderID,'Pending order older than three days');
        FETCH NEXT FROM order_cursor INTO @OrderID;
    END
    CLOSE order_cursor;
    DEALLOCATE order_cursor;
END;
GO

EXEC dbo.usp_FollowUpOldPendingOrders_Cursor;
GO

-- Set-based equivalent: processes all qualifying orders in one INSERT.
INSERT INTO dbo.OrderFollowUps(OrderID,Note)
SELECT o.OrderID,'Pending order older than three days'
FROM dbo.Orders o
WHERE o.OrderStatus='Pending'
  AND o.OrderDate < DATEADD(DAY,-3,CAST(GETDATE() AS DATE))
  AND NOT EXISTS (
      SELECT 1 FROM dbo.OrderFollowUps f
      WHERE f.OrderID=o.OrderID AND f.Note='Pending order older than three days'
  );
GO

SELECT * FROM dbo.OrderFollowUps ORDER BY FollowUpID;
GO
