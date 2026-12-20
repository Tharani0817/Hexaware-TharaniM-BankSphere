
-- =====================================================
-- HEXAWARE DAY 05
-- SET 02: BANK BRANCH ACCOUNTS
-- TASK 3 AND TASK 4
-- SQL SERVER 2025
-- =====================================================

USE BankAccountsDB;
GO

-- =====================================================
-- TASK 4: INSERT SAMPLE RECORDS
-- =====================================================

-- INSERT CUSTOMERS

INSERT INTO dbo.Customer
(customer_name, address, email)
VALUES
('Arun Kumar','Coimbatore','arun@email.com'),
('Priya Sharma','Chennai','priya@email.com'),
('Rahul Raj','Bangalore','rahul@email.com'),
('Divya S','Madurai','divya@email.com'),
('Kavin M','Trichy','kavin@email.com'),
('Meena R','Salem','meena@email.com'),
('Vijay Kumar','Erode','vijay@email.com'),
('Anitha P','Kochi','anitha@email.com'),
('Suresh B','Mumbai','suresh@email.com'),
('Nisha K','Delhi','nisha@email.com');
GO

-- INSERT RELATIONSHIP MANAGERS

INSERT INTO dbo.RelationshipManager
(manager_name, manager_phone)
VALUES
('Ramesh','9000000001'),
('Sathish','9000000002'),
('Karthik','9000000003'),
('Deepa','9000000004'),
('Anand','9000000005'),
('Priyanka','9000000006'),
('Mohan','9000000007'),
('Keerthi','9000000008'),
('Ravi','9000000009'),
('Lakshmi','9000000010');
GO

-- INSERT BRANCHES

INSERT INTO dbo.Branch
(branch_name, location, manager_id)
VALUES
('Coimbatore Main','Coimbatore',1),
('Chennai Central','Chennai',2),
('Bangalore Main','Bangalore',3),
('Madurai Branch','Madurai',4),
('Trichy Branch','Trichy',5),
('Salem Branch','Salem',6),
('Erode Branch','Erode',7),
('Kochi Branch','Kochi',8),
('Mumbai Branch','Mumbai',9),
('Delhi Branch','Delhi',10);
GO

-- INSERT ACCOUNTS

INSERT INTO dbo.Account
(account_number, customer_id, branch_id,
 account_type, balance, opened_date)
VALUES
('ACC1001',1,1,'Savings',25000,'2026-10-02'),
('ACC1002',2,2,'Current',75000,'2026-10-05'),
('ACC1003',3,3,'Savings',45000,'2026-10-10'),
('ACC1004',4,4,'Savings',30000,'2026-10-15'),
('ACC1005',5,5,'Current',90000,'2026-10-18'),
('ACC1006',6,6,'Savings',15000,'2026-10-20'),
('ACC1007',7,7,'Current',60000,'2026-11-02'),
('ACC1008',8,8,'Savings',55000,'2026-11-10'),
('ACC1009',9,9,'Current',80000,'2026-11-15'),
('ACC1010',10,10,'Savings',35000,'2026-11-20');
GO

-- VERIFY INSERTIONS

SELECT * FROM dbo.Customer;
SELECT * FROM dbo.RelationshipManager;
SELECT * FROM dbo.Branch;
SELECT * FROM dbo.Account;
GO

-- =====================================================
-- UPDATE SAMPLE RECORD
-- =====================================================

UPDATE dbo.Account
SET balance = 30000
WHERE account_number = 'ACC1001';
GO

-- =====================================================
-- DELETE SAMPLE RECORD
-- =====================================================

-- Demonstration: remove a test customer without accounts.

INSERT INTO dbo.Customer
(customer_name, address, email)
VALUES
('Temporary Customer','Chennai','temporary@email.com');
GO

DELETE FROM dbo.Customer
WHERE email = 'temporary@email.com';
GO

-- =====================================================
-- WHERE WITH AND
-- =====================================================

SELECT *
FROM dbo.Account
WHERE account_type = 'Savings'
AND balance > 20000;
GO

-- =====================================================
-- WHERE WITH OR
-- =====================================================

SELECT *
FROM dbo.Account
WHERE branch_id = 1
OR branch_id = 2;
GO

-- =====================================================
-- WHERE WITH IN
-- =====================================================

SELECT *
FROM dbo.Account
WHERE account_type IN ('Savings','Current');
GO

-- =====================================================
-- WHERE WITH BETWEEN
-- =====================================================

SELECT *
FROM dbo.Account
WHERE balance BETWEEN 20000 AND 60000;
GO

-- =====================================================
-- ACCOUNTS OPENED IN LAST QUARTER
-- WITH BALANCE ABOVE THRESHOLD
-- =====================================================

-- Assignment demonstration uses October-December 2026
-- as the selected quarter.

SELECT
    a.account_number,
    c.customer_name,
    a.account_type,
    b.branch_name,
    a.balance,
    a.opened_date
FROM dbo.Account a
INNER JOIN dbo.Customer c
    ON a.customer_id = c.customer_id
INNER JOIN dbo.Branch b
    ON a.branch_id = b.branch_id
WHERE a.opened_date >= '2026-10-01'
AND a.opened_date < '2027-01-01'
AND a.balance > 20000;
GO

-- =====================================================
-- TASK 3: DROP, TRUNCATE AND DELETE
-- IDENTITY AND ROLLBACK DEMONSTRATION
-- =====================================================

-- TEST 1: DELETE

IF OBJECT_ID('dbo.DeleteTest','U') IS NOT NULL
    DROP TABLE dbo.DeleteTest;
GO

CREATE TABLE dbo.DeleteTest
(
    id INT IDENTITY(1,1) PRIMARY KEY,
    name VARCHAR(50)
);
GO

INSERT INTO dbo.DeleteTest(name)
VALUES ('A'),('B'),('C');
GO

SELECT * FROM dbo.DeleteTest;

BEGIN TRANSACTION;

DELETE FROM dbo.DeleteTest;

SELECT * FROM dbo.DeleteTest;

ROLLBACK TRANSACTION;

-- Check rollback restores rows.
SELECT * FROM dbo.DeleteTest;

-- Check next identity value.
INSERT INTO dbo.DeleteTest(name)
VALUES ('D');

SELECT * FROM dbo.DeleteTest;
GO

-- TEST 2: TRUNCATE

IF OBJECT_ID('dbo.TruncateTest','U') IS NOT NULL
    DROP TABLE dbo.TruncateTest;
GO

CREATE TABLE dbo.TruncateTest
(
    id INT IDENTITY(1,1) PRIMARY KEY,
    name VARCHAR(50)
);
GO

INSERT INTO dbo.TruncateTest(name)
VALUES ('A'),('B'),('C');
GO

SELECT * FROM dbo.TruncateTest;

BEGIN TRANSACTION;

TRUNCATE TABLE dbo.TruncateTest;

SELECT * FROM dbo.TruncateTest;

ROLLBACK TRANSACTION;

-- Rows are restored by rollback.
SELECT * FROM dbo.TruncateTest;

-- Identity value behaviour after rollback:
INSERT INTO dbo.TruncateTest(name)
VALUES ('D');

SELECT * FROM dbo.TruncateTest;
GO

-- TEST 3: DROP

IF OBJECT_ID('dbo.DropTest','U') IS NOT NULL
    DROP TABLE dbo.DropTest;
GO

CREATE TABLE dbo.DropTest
(
    id INT IDENTITY(1,1) PRIMARY KEY,
    name VARCHAR(50)
);
GO

INSERT INTO dbo.DropTest(name)
VALUES ('A'),('B'),('C');
GO

SELECT * FROM dbo.DropTest;

BEGIN TRANSACTION;

DROP TABLE dbo.DropTest;

-- Table no longer exists inside transaction.
SELECT OBJECT_ID('dbo.DropTest','U') AS TableInsideTransaction;

ROLLBACK TRANSACTION;

-- Table is restored after rollback.
SELECT * FROM dbo.DropTest;
GO

-- =====================================================
-- FINAL VERIFICATION
-- =====================================================

SELECT * FROM dbo.Account
ORDER BY account_id;

PRINT 'Set 02 SQL operations completed.';
GO
