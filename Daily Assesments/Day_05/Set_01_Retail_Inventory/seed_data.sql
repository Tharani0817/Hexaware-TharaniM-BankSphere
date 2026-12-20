
-- =====================================================
-- HEXAWARE DAY 05
-- SET 01: RETAIL INVENTORY
-- TASK 3 AND TASK 4
-- SQL SERVER 2025
-- =====================================================

USE RetailInventoryDB;
GO

-- TASK 3: INSERT AT LEAST 10 ROWS PER TABLE

-- 1. SUPPLIER

INSERT INTO dbo.Supplier (supplier_name, supplier_phone)
VALUES
('ABC Traders','9876543210'),
('XYZ Suppliers','9876543211'),
('Global Electronics','9876543212'),
('Tech World','9876543213'),
('Digital Mart','9876543214'),
('Smart Solutions','9876543215'),
('Prime Distributors','9876543216'),
('NextGen Supplies','9876543217'),
('Metro Traders','9876543218'),
('Universal Products','9876543219');
GO

-- 2. CATEGORY

INSERT INTO dbo.Category (category_name)
VALUES
('Electronics'),
('Accessories'),
('Computers'),
('Networking'),
('Storage'),
('Audio'),
('Mobile'),
('Gaming'),
('Office Equipment'),
('Peripherals');
GO

-- 3. WAREHOUSE

INSERT INTO dbo.Warehouse (warehouse_name)
VALUES
('Coimbatore'),
('Chennai'),
('Bangalore'),
('Mumbai'),
('Delhi'),
('Hyderabad'),
('Pune'),
('Kochi'),
('Trichy'),
('Madurai');
GO

-- 4. PRODUCT

INSERT INTO dbo.Product
(sku, product_name, category_id, supplier_id)
VALUES
('P101','Laptop',1,1),
('P102','Mouse',2,2),
('P103','Keyboard',2,3),
('P104','Monitor',1,4),
('P105','Router',4,5),
('P106','SSD',5,6),
('P107','Headphones',6,7),
('P108','Smartphone',7,8),
('P109','Gaming Controller',8,9),
('P110','Printer',9,10);
GO

-- 5. INVENTORY

INSERT INTO dbo.Inventory
(sku, warehouse_id, quantity, reorder_level)
VALUES
('P101',1,20,5),
('P102',2,50,10),
('P103',3,30,8),
('P104',4,15,5),
('P105',5,25,7),
('P106',6,40,10),
('P107',7,35,8),
('P108',8,18,5),
('P109',9,22,6),
('P110',10,12,4);
GO

-- VERIFY ALL TABLES

SELECT * FROM dbo.Supplier;
SELECT * FROM dbo.Category;
SELECT * FROM dbo.Warehouse;
SELECT * FROM dbo.Product;
SELECT * FROM dbo.Inventory;
GO

-- FOUR DELIBERATELY FAILING INSERTS

-- FAILURE 1: DUPLICATE PRIMARY KEY

BEGIN TRY
    INSERT INTO dbo.Product
    VALUES ('P101','Duplicate Laptop',1,1);
END TRY
BEGIN CATCH
    PRINT 'Duplicate key error:';
    PRINT ERROR_MESSAGE();
END CATCH;
GO

-- FAILURE 2: MISSING PARENT RECORD

BEGIN TRY
    INSERT INTO dbo.Product
    VALUES ('P111','Unknown Product',999,1);
END TRY
BEGIN CATCH
    PRINT 'Missing parent error:';
    PRINT ERROR_MESSAGE();
END CATCH;
GO

-- FAILURE 3: NEGATIVE QUANTITY

BEGIN TRY
    INSERT INTO dbo.Inventory
    VALUES ('P101',2,-10,5);
END TRY
BEGIN CATCH
    PRINT 'Negative quantity error:';
    PRINT ERROR_MESSAGE();
END CATCH;
GO

-- FAILURE 4: NULL MANDATORY COLUMN

BEGIN TRY
    INSERT INTO dbo.Supplier
    VALUES ('NULL','9876500000');
END TRY
BEGIN CATCH
    PRINT 'NULL mandatory column error:';
    PRINT ERROR_MESSAGE();
END CATCH;
GO

-- =====================================================
-- TASK 4: UPDATE AND DELETE
-- =====================================================

-- SUPPLIER BEFORE UPDATE

PRINT 'SUPPLIER BEFORE UPDATE';

SELECT *
FROM dbo.Supplier
WHERE supplier_name = 'ABC Traders';
GO

-- UPDATE SUPPLIER PHONE

UPDATE dbo.Supplier
SET supplier_phone = '9998887770'
WHERE supplier_name = 'ABC Traders';
GO

-- SUPPLIER AFTER UPDATE

PRINT 'SUPPLIER AFTER UPDATE';

SELECT *
FROM dbo.Supplier
WHERE supplier_name = 'ABC Traders';
GO

-- DISCONTINUED PRODUCT BEFORE DELETE

PRINT 'PRODUCT BEFORE DELETE';

SELECT *
FROM dbo.Product
WHERE sku = 'P110';
GO

-- DELETE DISCONTINUED PRODUCT

DELETE FROM dbo.Product
WHERE sku = 'P110';
GO

-- PRODUCT AFTER DELETE

PRINT 'PRODUCT AFTER DELETE';

SELECT *
FROM dbo.Product
WHERE sku = 'P110';
GO

-- VERIFY CASCADE DELETION

SELECT *
FROM dbo.Inventory
WHERE sku = 'P110';
GO

PRINT 'Set 01 Task 3 and Task 4 completed.';
GO
