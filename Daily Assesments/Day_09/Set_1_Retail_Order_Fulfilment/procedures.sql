-- Set 1: Stored procedure and functions
CREATE OR ALTER PROCEDURE dbo.usp_PlaceOrder
    @CustomerID INT,
    @ProductID INT,
    @Quantity INT,
    @OrderNumber INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;
    BEGIN TRY
        IF @Quantity <= 0 THROW 50001, 'Quantity must be greater than zero.', 1;
        IF NOT EXISTS (SELECT 1 FROM dbo.Customers WHERE CustomerID=@CustomerID)
            THROW 50002, 'Customer does not exist.', 1;

        BEGIN TRANSACTION;
        DECLARE @Stock INT, @Price DECIMAL(10,2);
        SELECT @Stock=StockQty, @Price=SellingPrice
        FROM dbo.Products WITH (UPDLOCK, HOLDLOCK) WHERE ProductID=@ProductID;

        IF @Stock IS NULL THROW 50003, 'Product does not exist.', 1;
        IF @Stock < @Quantity THROW 50004, 'Insufficient stock.', 1;

        INSERT INTO dbo.Orders(CustomerID,OrderDate,OrderStatus)
        VALUES (@CustomerID,CAST(GETDATE() AS DATE),'Pending');
        SET @OrderNumber = CONVERT(INT,SCOPE_IDENTITY());

        INSERT INTO dbo.OrderLines(OrderID,ProductID,Quantity,UnitPrice)
        VALUES (@OrderNumber,@ProductID,@Quantity,@Price);

        UPDATE dbo.Products SET StockQty=StockQty-@Quantity WHERE ProductID=@ProductID;
        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        IF XACT_STATE() <> 0 ROLLBACK TRANSACTION;
        THROW;
    END CATCH
END;
GO

CREATE OR ALTER FUNCTION dbo.fn_OrderTotalWithTax (@OrderID INT)
RETURNS DECIMAL(12,2)
AS
BEGIN
    DECLARE @Total DECIMAL(12,2);
    SELECT @Total = SUM(Quantity * UnitPrice) * 1.18
    FROM dbo.OrderLines WHERE OrderID=@OrderID;
    RETURN COALESCE(@Total,0);
END;
GO

CREATE OR ALTER FUNCTION dbo.fn_CustomerOrders (@CustomerID INT)
RETURNS TABLE
AS
RETURN
(
    SELECT o.OrderID, o.OrderDate, o.OrderStatus,
           SUM(ol.Quantity*ol.UnitPrice) AS OrderSubtotal
    FROM dbo.Orders o
    JOIN dbo.OrderLines ol ON ol.OrderID=o.OrderID
    WHERE o.CustomerID=@CustomerID
    GROUP BY o.OrderID,o.OrderDate,o.OrderStatus
);
GO

DECLARE @NewOrder INT;
EXEC dbo.usp_PlaceOrder @CustomerID=1,@ProductID=102,@Quantity=1,@OrderNumber=@NewOrder OUTPUT;
SELECT @NewOrder AS NewOrderNumber, dbo.fn_OrderTotalWithTax(@NewOrder) AS TotalWith18PercentTax;
SELECT * FROM dbo.fn_CustomerOrders(1);
GO
