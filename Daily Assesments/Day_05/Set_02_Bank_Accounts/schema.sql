
-- =====================================================
-- HEXAWARE DAY 05
-- SET 02: BANK BRANCH ACCOUNTS
-- TASK 1 AND TASK 2
-- SQL SERVER 2025
-- =====================================================

-- CREATE DATABASE

IF DB_ID('BankAccountsDB') IS NULL
BEGIN
    CREATE DATABASE BankAccountsDB;
END;
GO

USE BankAccountsDB;
GO

-- 1. CUSTOMER TABLE

IF OBJECT_ID('dbo.Customer', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.Customer
    (
        customer_id INT IDENTITY(1,1),

        customer_name VARCHAR(100) NOT NULL,

        address VARCHAR(200) NOT NULL,

        email VARCHAR(100) NOT NULL,

        CONSTRAINT PK_Customer
            PRIMARY KEY (customer_id),

        CONSTRAINT UQ_Customer_Email
            UNIQUE (email)
    );
END;
GO

-- 2. RELATIONSHIP MANAGER TABLE

IF OBJECT_ID('dbo.RelationshipManager', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.RelationshipManager
    (
        manager_id INT IDENTITY(1,1),

        manager_name VARCHAR(100) NOT NULL,

        manager_phone VARCHAR(15) NOT NULL,

        CONSTRAINT PK_RelationshipManager
            PRIMARY KEY (manager_id),

        CONSTRAINT UQ_Manager_Phone
            UNIQUE (manager_phone)
    );
END;
GO

-- 3. BRANCH TABLE

IF OBJECT_ID('dbo.Branch', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.Branch
    (
        branch_id INT IDENTITY(1,1),

        branch_name VARCHAR(100) NOT NULL,

        location VARCHAR(100) NOT NULL,

        manager_id INT NOT NULL,

        CONSTRAINT PK_Branch
            PRIMARY KEY (branch_id),

        CONSTRAINT FK_Branch_Manager
            FOREIGN KEY (manager_id)
            REFERENCES dbo.RelationshipManager(manager_id)
            ON UPDATE CASCADE
    );
END;
GO

-- 4. ACCOUNT TABLE

IF OBJECT_ID('dbo.Account', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.Account
    (
        account_id INT IDENTITY(1,1),

        account_number VARCHAR(20) NOT NULL,

        customer_id INT NOT NULL,

        branch_id INT NOT NULL,

        account_type VARCHAR(20) NOT NULL,

        balance DECIMAL(12,2) NOT NULL,

        opened_date DATE NOT NULL,

        CONSTRAINT PK_Account
            PRIMARY KEY (account_id),

        CONSTRAINT UQ_Account_Number
            UNIQUE (account_number),

        -- Composite candidate key under the
        -- documented one-account-per-type-per-branch assumption.
        CONSTRAINT UQ_Account_Customer_Type_Branch
            UNIQUE (customer_id, account_type, branch_id),

        CONSTRAINT CK_Account_Type
            CHECK (account_type IN ('Savings', 'Current')),

        CONSTRAINT CK_Savings_Balance
            CHECK (
                account_type <> 'Savings'
                OR balance >= 0
            ),

        CONSTRAINT CK_Account_Balance
            CHECK (balance >= 0),

        CONSTRAINT FK_Account_Customer
            FOREIGN KEY (customer_id)
            REFERENCES dbo.Customer(customer_id)
            ON UPDATE CASCADE
            ON DELETE NO ACTION,

        CONSTRAINT FK_Account_Branch
            FOREIGN KEY (branch_id)
            REFERENCES dbo.Branch(branch_id)
            ON UPDATE CASCADE
            ON DELETE NO ACTION
    );
END;
GO

-- VERIFY TABLES

SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE'
ORDER BY TABLE_NAME;
GO

PRINT 'BankAccountsDB schema created successfully.';
GO
