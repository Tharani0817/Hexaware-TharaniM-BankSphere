
-- =====================================================
-- HEXAWARE DAY 08
-- SET 03: RETAIL INVENTORY RESERVATION
-- SQL SERVER 2025
-- =====================================================

-- CREATE TABLES

IF OBJECT_ID('dbo.OrderLines','U') IS NULL
BEGIN
    CREATE TABLE dbo.OrderLines
    (
        order_line_id INT IDENTITY(1,1) PRIMARY KEY,
        order_id INT NOT NULL,
        product_id INT NOT NULL,
        quantity INT NOT NULL,
        unit_price DECIMAL(10,2) NOT NULL,

        CONSTRAINT CK_OrderLine_Quantity
            CHECK (quantity > 0)
    );
END;
GO

IF OBJECT_ID('dbo.Orders','U') IS NULL
BEGIN
    CREATE TABLE dbo.Orders
    (
        order_id INT IDENTITY(1,1) PRIMARY KEY,
        customer_id INT NOT NULL,
        order_date DATETIME2 DEFAULT SYSDATETIME(),
        order_status VARCHAR(20) NOT NULL
    );
END;
GO

IF OBJECT_ID('dbo.Products','U') IS NULL
BEGIN
    CREATE TABLE dbo.Products
    (
        product_id INT PRIMARY KEY,
        product_name VARCHAR(100) NOT NULL,
        category_id INT NOT NULL,
        stock_quantity INT NOT NULL,
        unit_price DECIMAL(10,2) NOT NULL,

        CONSTRAINT CK_Product_Stock
            CHECK (stock_quantity >= 0)
    );
END;
GO

IF OBJECT_ID('dbo.Categories','U') IS NULL
BEGIN
    CREATE TABLE dbo.Categories
    (
        category_id INT PRIMARY KEY,
        category_name VARCHAR(100) NOT NULL
    );
END;
GO

-- SAMPLE DATA

IF NOT EXISTS (SELECT 1 FROM dbo.Categories)
BEGIN
    INSERT INTO dbo.Categories
    VALUES
    (1,'Electronics'),
    (2,'Accessories');
END;
GO

IF NOT EXISTS (SELECT 1 FROM dbo.Products)
BEGIN
    INSERT INTO dbo.Products
    VALUES
    (101,'Laptop',1,20,50000),
    (102,'Mouse',2,50,800),
    (103,'Keyboard',2,5,1500),
    (104,'Monitor',1,10,12000);
END;
GO

-- =====================================================
-- TASK 1: ATOMIC INVENTORY RESERVATION
-- =====================================================

DECLARE
    @CustomerID INT = 1001,
    @ProductID INT = 101,
    @Quantity INT = 2,
    @OrderID INT,
    @UnitPrice DECIMAL(10,2);

BEGIN TRY

    BEGIN TRANSACTION;

    IF @Quantity <= 0
        THROW 52001, 'Quantity must be positive.', 1;

    -- LOCK AND CHECK STOCK

    SELECT @UnitPrice = unit_price
    FROM dbo.Products WITH (UPDLOCK, HOLDLOCK)
    WHERE product_id = @ProductID
    AND stock_quantity >= @Quantity;

    IF @UnitPrice IS NULL
        THROW 52002, 'Product unavailable or insufficient stock.', 1;

    -- DECREMENT STOCK

    UPDATE dbo.Products
    SET stock_quantity = stock_quantity - @Quantity
    WHERE product_id = @ProductID
    AND stock_quantity >= @Quantity;

    IF @@ROWCOUNT <> 1
        THROW 52003, 'Stock reservation failed.', 1;

    -- INSERT ORDER

    INSERT INTO dbo.Orders
    (
        customer_id,
        order_status
    )
    VALUES
    (
        @CustomerID,
        'Reserved'
    );

    SET @OrderID = SCOPE_IDENTITY();

    -- INSERT ORDER LINE

    INSERT INTO dbo.OrderLines
    (
        order_id,
        product_id,
        quantity,
        unit_price
    )
    VALUES
    (
        @OrderID,
        @ProductID,
        @Quantity,
        @UnitPrice
    );

    COMMIT TRANSACTION;

    PRINT 'Inventory reserved and order created.';

END TRY
BEGIN CATCH

    IF XACT_STATE() <> 0
        ROLLBACK TRANSACTION;

    PRINT 'Reservation failed: ' + ERROR_MESSAGE();

END CATCH;
GO

-- =====================================================
-- TASK 1: DEMONSTRATE ROLLBACK
-- INSUFFICIENT STOCK
-- =====================================================

DECLARE
    @ProductID2 INT = 103,
    @Quantity2 INT = 100,
    @OrderID2 INT;

SELECT *
FROM dbo.Products
WHERE product_id = @ProductID2;
GO

BEGIN TRY

    BEGIN TRANSACTION;

    UPDATE dbo.Products
    SET stock_quantity = stock_quantity - 100
    WHERE product_id = 103
    AND stock_quantity >= 100;

    IF @@ROWCOUNT <> 1
        THROW 52004, 'Insufficient stock. Reservation cancelled.', 1;

    INSERT INTO dbo.Orders
    (customer_id, order_status)
    VALUES
    (1002,'Reserved');

    SET @OrderID2 = SCOPE_IDENTITY();

    INSERT INTO dbo.OrderLines
    (order_id, product_id, quantity, unit_price)
    SELECT
        @OrderID2,
        product_id,
        100,
        unit_price
    FROM dbo.Products
    WHERE product_id = 103;

    COMMIT TRANSACTION;

END TRY
BEGIN CATCH

    IF XACT_STATE() <> 0
        ROLLBACK TRANSACTION;

    PRINT ERROR_MESSAGE();

END CATCH;
GO

-- VERIFY STOCK AFTER FAILED RESERVATION

SELECT *
FROM dbo.Products
WHERE product_id = 103;
GO

-- =====================================================
-- TASK 2: CORRELATED SUBQUERY
-- PRODUCTS BELOW CATEGORY AVERAGE STOCK
-- =====================================================

SELECT
    p.product_id,
    p.product_name,
    p.category_id,
    p.stock_quantity
FROM dbo.Products p
WHERE p.stock_quantity <
(
    SELECT AVG(
        CAST(p2.stock_quantity AS DECIMAL(10,2))
    )
    FROM dbo.Products p2
    WHERE p2.category_id = p.category_id
);
GO

PRINT 'Retail inventory reservation completed.';
GO
