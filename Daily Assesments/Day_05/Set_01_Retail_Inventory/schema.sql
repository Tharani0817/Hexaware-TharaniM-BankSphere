
-- =====================================================
-- HEXAWARE DAY 05
-- SET 01: RETAIL INVENTORY AND PRODUCT REVIEWS
-- TASK 2: DATABASE AND TABLE CREATION
-- Database: SQL Server 2025
-- =====================================================

-- STEP 1: CREATE DATABASE

IF DB_ID('RetailInventoryDB') IS NULL
BEGIN
    CREATE DATABASE RetailInventoryDB;
END;
GO

USE RetailInventoryDB;
GO

-- STEP 2: CREATE SUPPLIER TABLE

IF OBJECT_ID('dbo.Supplier', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.Supplier
    (
        supplier_id INT IDENTITY(1,1),

        supplier_name VARCHAR(100) NOT NULL,

        supplier_phone VARCHAR(15) NOT NULL,

        CONSTRAINT PK_Supplier
            PRIMARY KEY (supplier_id),

        CONSTRAINT UQ_Supplier_Phone
            UNIQUE (supplier_phone)
    );
END;
GO

-- STEP 3: CREATE CATEGORY TABLE

IF OBJECT_ID('dbo.Category', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.Category
    (
        category_id INT IDENTITY(1,1),

        category_name VARCHAR(100) NOT NULL,

        CONSTRAINT PK_Category
            PRIMARY KEY (category_id),

        CONSTRAINT UQ_Category_Name
            UNIQUE (category_name)
    );
END;
GO

-- STEP 4: CREATE WAREHOUSE TABLE

IF OBJECT_ID('dbo.Warehouse', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.Warehouse
    (
        warehouse_id INT IDENTITY(1,1),

        warehouse_name VARCHAR(100) NOT NULL,

        CONSTRAINT PK_Warehouse
            PRIMARY KEY (warehouse_id),

        CONSTRAINT UQ_Warehouse_Name
            UNIQUE (warehouse_name)
    );
END;
GO

-- STEP 5: CREATE PRODUCT TABLE

IF OBJECT_ID('dbo.Product', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.Product
    (
        sku VARCHAR(20) NOT NULL,

        product_name VARCHAR(100) NOT NULL,

        category_id INT NOT NULL,

        supplier_id INT NOT NULL,

        CONSTRAINT PK_Product
            PRIMARY KEY (sku),

        CONSTRAINT FK_Product_Category
            FOREIGN KEY (category_id)
            REFERENCES dbo.Category(category_id)
            ON UPDATE CASCADE,

        CONSTRAINT FK_Product_Supplier
            FOREIGN KEY (supplier_id)
            REFERENCES dbo.Supplier(supplier_id)
            ON UPDATE CASCADE
    );
END;
GO

-- STEP 6: CREATE INVENTORY TABLE

IF OBJECT_ID('dbo.Inventory', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.Inventory
    (
        sku VARCHAR(20) NOT NULL,

        warehouse_id INT NOT NULL,

        quantity INT NOT NULL
            CONSTRAINT DF_Inventory_Quantity DEFAULT 0,

        reorder_level INT NOT NULL
            CONSTRAINT DF_Inventory_Reorder DEFAULT 5,

        CONSTRAINT PK_Inventory
            PRIMARY KEY (sku, warehouse_id),

        CONSTRAINT CK_Inventory_Quantity
            CHECK (quantity >= 0),

        CONSTRAINT CK_Inventory_Reorder
            CHECK (reorder_level >= 0),

        CONSTRAINT FK_Inventory_Product
            FOREIGN KEY (sku)
            REFERENCES dbo.Product(sku)
            ON DELETE CASCADE
            ON UPDATE CASCADE,

        CONSTRAINT FK_Inventory_Warehouse
            FOREIGN KEY (warehouse_id)
            REFERENCES dbo.Warehouse(warehouse_id)
            ON UPDATE CASCADE
    );
END;
GO

-- STEP 7: VERIFY TABLES

SELECT
    TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE'
ORDER BY TABLE_NAME;
GO

PRINT 'RetailInventoryDB created successfully!';
GO
