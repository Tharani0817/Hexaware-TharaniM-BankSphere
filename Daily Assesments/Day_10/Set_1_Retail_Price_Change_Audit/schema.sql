-- Set 1: Retail Price Change Audit
CREATE TABLE dbo.Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL,
    CostPrice DECIMAL(10,2) NOT NULL CHECK (CostPrice >= 0),
    SellingPrice DECIMAL(10,2) NOT NULL CHECK (SellingPrice >= 0)
);
CREATE TABLE dbo.PriceAudit (
    AuditID INT IDENTITY(1,1) PRIMARY KEY,
    ProductID INT NOT NULL,
    OldPrice DECIMAL(10,2) NOT NULL,
    NewPrice DECIMAL(10,2) NOT NULL,
    ChangedBy SYSNAME NOT NULL,
    ChangedAt DATETIME2 NOT NULL
);
CREATE TABLE dbo.RejectedPriceAttempts (
    AttemptID INT IDENTITY(1,1) PRIMARY KEY,
    ProductID INT NOT NULL,
    AttemptedPrice DECIMAL(10,2) NOT NULL,
    CostPrice DECIMAL(10,2) NOT NULL,
    AttemptedBy SYSNAME NOT NULL,
    AttemptedAt DATETIME2 NOT NULL,
    Reason VARCHAR(200) NOT NULL
);
INSERT INTO dbo.Products VALUES
(1,'Keyboard',500,750),(2,'Mouse',200,350),(3,'Monitor',6000,8500),
(4,'Webcam',900,1200),(5,'Headset',700,1000);
GO
