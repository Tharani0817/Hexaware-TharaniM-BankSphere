-- Set 1: Retail Order Fulfilment - sample schema
-- Run this file first in the database you selected in SSMS.
CREATE TABLE dbo.Customers (
    CustomerID INT PRIMARY KEY, CustomerName VARCHAR(100) NOT NULL, Email VARCHAR(150)
);
CREATE TABLE dbo.Suppliers (
    SupplierID INT PRIMARY KEY, SupplierName VARCHAR(100) NOT NULL
);
CREATE TABLE dbo.Products (
    ProductID INT PRIMARY KEY, ProductName VARCHAR(100) NOT NULL,
    CostPrice DECIMAL(10,2) NOT NULL, SellingPrice DECIMAL(10,2) NOT NULL,
    SupplierID INT NOT NULL REFERENCES dbo.Suppliers(SupplierID),
    StockQty INT NOT NULL CHECK (StockQty >= 0), ReorderLevel INT NOT NULL
);
CREATE TABLE dbo.Orders (
    OrderID INT IDENTITY(1001,1) PRIMARY KEY, CustomerID INT NOT NULL REFERENCES dbo.Customers(CustomerID),
    OrderDate DATE NOT NULL DEFAULT CAST(GETDATE() AS DATE), OrderStatus VARCHAR(30) NOT NULL DEFAULT 'Pending'
);
CREATE TABLE dbo.OrderLines (
    OrderLineID INT IDENTITY(1,1) PRIMARY KEY, OrderID INT NOT NULL REFERENCES dbo.Orders(OrderID),
    ProductID INT NOT NULL REFERENCES dbo.Products(ProductID), Quantity INT NOT NULL CHECK (Quantity > 0),
    UnitPrice DECIMAL(10,2) NOT NULL
);
CREATE TABLE dbo.OrderFollowUps (
    FollowUpID INT IDENTITY(1,1) PRIMARY KEY, OrderID INT NOT NULL REFERENCES dbo.Orders(OrderID),
    FollowUpDate DATETIME2 NOT NULL DEFAULT SYSDATETIME(), Note VARCHAR(200) NOT NULL
);
INSERT INTO dbo.Customers VALUES (1,'Asha Kumar','asha@example.com'),(2,'Ravi Das','ravi@example.com');
INSERT INTO dbo.Suppliers VALUES (10,'Metro Supply'),(11,'Prime Wholesale');
INSERT INTO dbo.Products VALUES
(101,'Keyboard',500,799,10,8,10),(102,'Mouse',250,399,11,30,8),(103,'Monitor',6500,8999,10,4,5);
INSERT INTO dbo.Orders(CustomerID,OrderDate,OrderStatus) VALUES
(1,DATEADD(DAY,-5,CAST(GETDATE() AS DATE)),'Pending'),
(2,DATEADD(DAY,-1,CAST(GETDATE() AS DATE)),'Shipped');
INSERT INTO dbo.OrderLines(OrderID,ProductID,Quantity,UnitPrice) VALUES (1001,102,2,399),(1002,101,1,799);
GO
