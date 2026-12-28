/*
 BankSphereDB - SQL Server 2019+
 File 01: Database schema and sample data
 Run this script in SQL Server Management Studio (SSMS).
*/

IF DB_ID(N'BankSphereDB') IS NULL
    CREATE DATABASE BankSphereDB;
GO

USE BankSphereDB;
GO

-- Drop child tables first so foreign-key dependencies do not block removal.
DROP TABLE IF EXISTS dbo.FraudFlag;
DROP TABLE IF EXISTS dbo.Card;
DROP TABLE IF EXISTS dbo.[Transaction];
DROP TABLE IF EXISTS dbo.Account;
DROP TABLE IF EXISTS dbo.Branch;
DROP TABLE IF EXISTS dbo.Customer;
GO

CREATE TABLE dbo.Customer (
    CustomerID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName NVARCHAR(50) NOT NULL,
    LastName NVARCHAR(50) NOT NULL,
    Email NVARCHAR(100) NOT NULL UNIQUE,
    NationalID NVARCHAR(30) NOT NULL UNIQUE
);

CREATE TABLE dbo.Branch (
    BranchID INT IDENTITY(1,1) PRIMARY KEY,
    BranchName NVARCHAR(100) NOT NULL,
    City NVARCHAR(50) NOT NULL
);

CREATE TABLE dbo.Account (
    AccountID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT NOT NULL,
    AccountType NVARCHAR(20) NOT NULL,
    Balance DECIMAL(15,2) NOT NULL,
    OpenedDate DATE NOT NULL,
    Status NVARCHAR(20) NOT NULL
        CONSTRAINT DF_Account_Status DEFAULT (N'Active'),
    CONSTRAINT FK_Account_Customer FOREIGN KEY (CustomerID)
        REFERENCES dbo.Customer(CustomerID),
    CONSTRAINT CK_Account_Balance CHECK (Balance >= 0),
    CONSTRAINT CK_Account_Type CHECK (AccountType IN (N'Savings', N'Checking')),
    CONSTRAINT CK_Account_Status CHECK (Status IN (N'Active', N'Frozen', N'Closed'))
);

CREATE TABLE dbo.[Transaction] (
    TransactionID INT IDENTITY(1,1) PRIMARY KEY,
    AccountID INT NOT NULL,
    TransactionType NVARCHAR(20) NOT NULL,
    Amount DECIMAL(15,2) NOT NULL,
    TransactionDate DATETIME2(0) NOT NULL,
    RelatedAccountID INT NULL,
    CONSTRAINT FK_Transaction_Account FOREIGN KEY (AccountID)
        REFERENCES dbo.Account(AccountID),
    CONSTRAINT CK_Transaction_Amount CHECK (Amount > 0),
    CONSTRAINT CK_Transaction_Type CHECK
        (TransactionType IN (N'Deposit', N'Withdrawal', N'Transfer'))
);

CREATE TABLE dbo.Card (
    CardID INT IDENTITY(1,1) PRIMARY KEY,
    AccountID INT NOT NULL,
    CardNumberMasked NVARCHAR(20) NOT NULL,
    ExpiryDate DATE NOT NULL,
    Status NVARCHAR(20) NOT NULL,
    CONSTRAINT FK_Card_Account FOREIGN KEY (AccountID)
        REFERENCES dbo.Account(AccountID),
    CONSTRAINT CK_Card_Status CHECK (Status IN (N'Active', N'Blocked', N'Expired'))
);

CREATE TABLE dbo.FraudFlag (
    FlagID INT IDENTITY(1,1) PRIMARY KEY,
    TransactionID INT NOT NULL,
    Reason NVARCHAR(200) NOT NULL,
    FlaggedOn DATETIME2(0) NOT NULL,
    Reviewed BIT NOT NULL
        CONSTRAINT DF_FraudFlag_Reviewed DEFAULT (0),
    CONSTRAINT FK_FraudFlag_Transaction FOREIGN KEY (TransactionID)
        REFERENCES dbo.[Transaction](TransactionID)
);
GO

-- 10 customers
INSERT INTO dbo.Customer (FirstName, LastName, Email, NationalID) VALUES
(N'Arun',N'Kumar',N'arun.kumar@mail.com',N'NID1001'),
(N'Priya',N'Sharma',N'priya.sharma@mail.com',N'NID1002'),
(N'Karthik',N'Rajan',N'karthik.rajan@mail.com',N'NID1003'),
(N'Meena',N'Devi',N'meena.devi@mail.com',N'NID1004'),
(N'Rahul',N'Verma',N'rahul.verma@mail.com',N'NID1005'),
(N'Divya',N'S',N'divya.s@mail.com',N'NID1006'),
(N'Vijay',N'Anand',N'vijay.anand@mail.com',N'NID1007'),
(N'Nisha',N'K',N'nisha.k@mail.com',N'NID1008'),
(N'Sanjay',N'M',N'sanjay.m@mail.com',N'NID1009'),
(N'Asha',N'R',N'asha.r@mail.com',N'NID1010');

-- 10 branches
INSERT INTO dbo.Branch (BranchName, City) VALUES
(N'Central Branch',N'Coimbatore'),
(N'Gandhipuram Branch',N'Coimbatore'),
(N'RS Puram Branch',N'Coimbatore'),
(N'T Nagar Branch',N'Chennai'),
(N'Anna Nagar Branch',N'Chennai'),
(N'Adyar Branch',N'Chennai'),
(N'Town Hall Branch',N'Erode'),
(N'Main Branch',N'Salem'),
(N'West Branch',N'Tiruppur'),
(N'City Branch',N'Madurai');

-- 12 accounts
INSERT INTO dbo.Account (CustomerID, AccountType, Balance, OpenedDate, Status) VALUES
(1,N'Savings',25000.00,'2024-01-10',N'Active'),
(1,N'Checking',12000.00,'2024-03-15',N'Active'),
(2,N'Savings',45000.00,'2023-06-20',N'Active'),
(3,N'Checking',8000.00,'2024-02-05',N'Active'),
(4,N'Savings',32000.00,'2022-11-12',N'Frozen'),
(5,N'Checking',15000.00,'2023-09-01',N'Active'),
(6,N'Savings',60000.00,'2021-05-18',N'Active'),
(7,N'Checking',5000.00,'2024-04-22',N'Closed'),
(8,N'Savings',27500.00,'2022-08-30',N'Active'),
(9,N'Checking',19000.00,'2023-12-11',N'Active'),
(10,N'Savings',72000.00,'2020-07-07',N'Active'),
(2,N'Checking',9000.00,'2024-05-01',N'Active');

-- 15 transactions
INSERT INTO dbo.[Transaction]
(AccountID, TransactionType, Amount, TransactionDate, RelatedAccountID) VALUES
(1,N'Deposit',5000.00,'2026-12-01T09:15:00',NULL),
(1,N'Withdrawal',1500.00,'2026-12-02T11:20:00',NULL),
(2,N'Transfer',2000.00,'2026-12-03T10:00:00',3),
(3,N'Deposit',10000.00,'2026-12-04T12:30:00',NULL),
(3,N'Withdrawal',2500.00,'2026-12-05T14:10:00',NULL),
(4,N'Transfer',1000.00,'2026-12-06T09:05:00',1),
(5,N'Withdrawal',500.00,'2026-12-07T16:00:00',NULL),
(6,N'Deposit',3000.00,'2026-12-08T10:45:00',NULL),
(7,N'Withdrawal',4000.00,'2026-12-09T13:15:00',NULL),
(9,N'Transfer',1500.00,'2026-12-10T15:30:00',10),
(10,N'Deposit',7000.00,'2026-12-11T09:40:00',NULL),
(11,N'Withdrawal',2000.00,'2026-12-12T17:10:00',NULL),
(12,N'Transfer',3000.00,'2026-12-13T08:30:00',1),
(1,N'Transfer',500.00,'2026-12-13T08:35:00',3),
(1,N'Transfer',750.00,'2026-12-13T08:40:00',6);

-- 10 cards
INSERT INTO dbo.Card (AccountID, CardNumberMasked, ExpiryDate, Status) VALUES
(1,N'**** **** **** 1001','2028-05-31',N'Active'),
(2,N'**** **** **** 1002','2027-09-30',N'Active'),
(3,N'**** **** **** 1003','2029-01-31',N'Active'),
(4,N'**** **** **** 1004','2026-06-30',N'Expired'),
(5,N'**** **** **** 1005','2028-11-30',N'Blocked'),
(6,N'**** **** **** 1006','2027-03-31',N'Active'),
(7,N'**** **** **** 1007','2026-12-31',N'Active'),
(9,N'**** **** **** 1009','2029-07-31',N'Active'),
(10,N'**** **** **** 1010','2027-12-31',N'Blocked'),
(11,N'**** **** **** 1011','2028-08-31',N'Active');

-- 10 fraud flags
INSERT INTO dbo.FraudFlag (TransactionID, Reason, FlaggedOn, Reviewed) VALUES
(3,N'Repeated transfer activity','2026-12-03T10:05:00',0),
(6,N'Unusual transfer amount','2026-12-06T09:10:00',1),
(7,N'Withdrawal from frozen account','2026-12-07T16:05:00',0),
(9,N'High-value withdrawal pattern','2026-12-09T13:20:00',0),
(10,N'Transfer to a new destination','2026-12-10T15:35:00',1),
(12,N'Unusual transaction time','2026-12-12T17:15:00',0),
(13,N'Rapid repeated transfer','2026-12-13T08:35:00',0),
(14,N'Rapid repeated transfer','2026-12-13T08:40:00',0),
(15,N'Rapid repeated transfer','2026-12-13T08:45:00',0),
(5,N'Multiple withdrawals detected','2026-12-05T14:15:00',1);
GO

-- Verify that every table has at least 10 rows.
SELECT N'Customer' AS TableName, COUNT(*) AS TotalRows FROM dbo.Customer
UNION ALL SELECT N'Branch', COUNT(*) FROM dbo.Branch
UNION ALL SELECT N'Account', COUNT(*) FROM dbo.Account
UNION ALL SELECT N'Transaction', COUNT(*) FROM dbo.[Transaction]
UNION ALL SELECT N'Card', COUNT(*) FROM dbo.Card
UNION ALL SELECT N'FraudFlag', COUNT(*) FROM dbo.FraudFlag;
GO
