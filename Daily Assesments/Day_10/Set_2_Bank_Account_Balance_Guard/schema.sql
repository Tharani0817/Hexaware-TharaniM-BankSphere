-- Set 2: Bank Account Balance Guard
CREATE TABLE dbo.Accounts (
    AccountID INT PRIMARY KEY,
    AccountHolder VARCHAR(100) NOT NULL,
    AccountType VARCHAR(20) NOT NULL CHECK (AccountType IN ('Savings','Current')),
    Balance DECIMAL(12,2) NOT NULL CHECK (Balance >= 0)
);
CREATE TABLE dbo.AccountTransaction (
    TransactionID INT IDENTITY(1,1) PRIMARY KEY,
    AccountID INT NOT NULL REFERENCES dbo.Accounts(AccountID),
    Amount DECIMAL(12,2) NOT NULL,
    TransactionType VARCHAR(20) NOT NULL,
    CreatedAt DATETIME2 NOT NULL DEFAULT SYSDATETIME()
);
CREATE TABLE dbo.AccountTransactionAudit (
    AuditID INT IDENTITY(1,1) PRIMARY KEY,
    TransactionID INT NOT NULL,
    ActionType VARCHAR(10) NOT NULL,
    OldAccountID INT NULL,
    NewAccountID INT NULL,
    OldAmount DECIMAL(12,2) NULL,
    NewAmount DECIMAL(12,2) NULL,
    ChangedBy SYSNAME NOT NULL,
    ChangedAt DATETIME2 NOT NULL
);
INSERT INTO dbo.Accounts VALUES
(101,'Anu','Savings',5000),(102,'Bala','Savings',3000),
(103,'Charan','Current',2500),(104,'Divya','Savings',7000),
(105,'Eshan','Savings',1500);
INSERT INTO dbo.AccountTransaction(AccountID,Amount,TransactionType)
VALUES (101,500,'Deposit'),(102,200,'Deposit');
GO
