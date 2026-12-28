-- BankSphereDB | MySQL 8
-- File 1: schema_and_sample_data.sql

CREATE DATABASE IF NOT EXISTS BankSphereDB;
USE BankSphereDB;

SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS FraudFlag;
DROP TABLE IF EXISTS Card;
DROP TABLE IF EXISTS `Transaction`;
DROP TABLE IF EXISTS Account;
DROP TABLE IF EXISTS Branch;
DROP TABLE IF EXISTS Customer;
SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE Customer (
    CustomerID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE,
    NationalID VARCHAR(30) NOT NULL UNIQUE
);

CREATE TABLE Branch (
    BranchID INT AUTO_INCREMENT PRIMARY KEY,
    BranchName VARCHAR(100) NOT NULL,
    City VARCHAR(50) NOT NULL
);

CREATE TABLE Account (
    AccountID INT AUTO_INCREMENT PRIMARY KEY,
    CustomerID INT NOT NULL,
    AccountType VARCHAR(20) NOT NULL,
    Balance DECIMAL(15,2) NOT NULL CHECK (Balance >= 0),
    OpenedDate DATE NOT NULL,
    Status VARCHAR(20) NOT NULL DEFAULT 'Active',
    CONSTRAINT fk_account_customer FOREIGN KEY (CustomerID)
        REFERENCES Customer(CustomerID),
    CONSTRAINT chk_account_type CHECK (AccountType IN ('Savings', 'Checking')),
    CONSTRAINT chk_account_status CHECK (Status IN ('Active', 'Frozen', 'Closed'))
);

CREATE TABLE `Transaction` (
    TransactionID INT AUTO_INCREMENT PRIMARY KEY,
    AccountID INT NOT NULL,
    TransactionType VARCHAR(20) NOT NULL,
    Amount DECIMAL(15,2) NOT NULL CHECK (Amount > 0),
    TransactionDate DATETIME NOT NULL,
    RelatedAccountID INT NULL,
    CONSTRAINT fk_transaction_account FOREIGN KEY (AccountID)
        REFERENCES Account(AccountID),
    CONSTRAINT chk_transaction_type CHECK
        (TransactionType IN ('Deposit', 'Withdrawal', 'Transfer'))
);

CREATE TABLE Card (
    CardID INT AUTO_INCREMENT PRIMARY KEY,
    AccountID INT NOT NULL,
    CardNumberMasked VARCHAR(20) NOT NULL,
    ExpiryDate DATE NOT NULL,
    Status VARCHAR(20) NOT NULL,
    CONSTRAINT fk_card_account FOREIGN KEY (AccountID)
        REFERENCES Account(AccountID),
    CONSTRAINT chk_card_status CHECK (Status IN ('Active', 'Blocked', 'Expired'))
);

CREATE TABLE FraudFlag (
    FlagID INT AUTO_INCREMENT PRIMARY KEY,
    TransactionID INT NOT NULL,
    Reason VARCHAR(200) NOT NULL,
    FlaggedOn DATETIME NOT NULL,
    Reviewed BOOLEAN NOT NULL DEFAULT FALSE,
    CONSTRAINT fk_fraud_transaction FOREIGN KEY (TransactionID)
        REFERENCES `Transaction`(TransactionID)
);

-- 10 customers
INSERT INTO Customer (FirstName, LastName, Email, NationalID) VALUES
('Arun','Kumar','arun.kumar@mail.com','NID1001'),
('Priya','Sharma','priya.sharma@mail.com','NID1002'),
('Karthik','Rajan','karthik.rajan@mail.com','NID1003'),
('Meena','Devi','meena.devi@mail.com','NID1004'),
('Rahul','Verma','rahul.verma@mail.com','NID1005'),
('Divya','S','divya.s@mail.com','NID1006'),
('Vijay','Anand','vijay.anand@mail.com','NID1007'),
('Nisha','K','nisha.k@mail.com','NID1008'),
('Sanjay','M','sanjay.m@mail.com','NID1009'),
('Asha','R','asha.r@mail.com','NID1010');

-- 10 branches
INSERT INTO Branch (BranchName, City) VALUES
('Central Branch','Coimbatore'),
('Gandhipuram Branch','Coimbatore'),
('RS Puram Branch','Coimbatore'),
('T Nagar Branch','Chennai'),
('Anna Nagar Branch','Chennai'),
('Adyar Branch','Chennai'),
('Town Hall Branch','Erode'),
('Main Branch','Salem'),
('West Branch','Tiruppur'),
('City Branch','Madurai');

-- 12 accounts
INSERT INTO Account (CustomerID, AccountType, Balance, OpenedDate, Status) VALUES
(1,'Savings',25000.00,'2024-01-10','Active'),
(1,'Checking',12000.00,'2024-03-15','Active'),
(2,'Savings',45000.00,'2023-06-20','Active'),
(3,'Checking',8000.00,'2024-02-05','Active'),
(4,'Savings',32000.00,'2022-11-12','Frozen'),
(5,'Checking',15000.00,'2023-09-01','Active'),
(6,'Savings',60000.00,'2021-05-18','Active'),
(7,'Checking',5000.00,'2024-04-22','Closed'),
(8,'Savings',27500.00,'2022-08-30','Active'),
(9,'Checking',19000.00,'2023-12-11','Active'),
(10,'Savings',72000.00,'2020-07-07','Active'),
(2,'Checking',9000.00,'2024-05-01','Active');

-- 15 transactions
INSERT INTO `Transaction`
(AccountID, TransactionType, Amount, TransactionDate, RelatedAccountID) VALUES
(1,'Deposit',5000.00,'2026-12-01 09:15:00',NULL),
(1,'Withdrawal',1500.00,'2026-12-02 11:20:00',NULL),
(2,'Transfer',2000.00,'2026-12-03 10:00:00',3),
(3,'Deposit',10000.00,'2026-12-04 12:30:00',NULL),
(3,'Withdrawal',2500.00,'2026-12-05 14:10:00',NULL),
(4,'Transfer',1000.00,'2026-12-06 09:05:00',1),
(5,'Withdrawal',500.00,'2026-12-07 16:00:00',NULL),
(6,'Deposit',3000.00,'2026-12-08 10:45:00',NULL),
(7,'Withdrawal',4000.00,'2026-12-09 13:15:00',NULL),
(9,'Transfer',1500.00,'2026-12-10 15:30:00',10),
(10,'Deposit',7000.00,'2026-12-11 09:40:00',NULL),
(11,'Withdrawal',2000.00,'2026-12-12 17:10:00',NULL),
(12,'Transfer',3000.00,'2026-12-13 08:30:00',1),
(1,'Transfer',500.00,'2026-12-13 08:35:00',3),
(1,'Transfer',750.00,'2026-12-13 08:40:00',6);

-- 10 cards
INSERT INTO Card (AccountID, CardNumberMasked, ExpiryDate, Status) VALUES
(1,'**** **** **** 1001','2028-05-31','Active'),
(2,'**** **** **** 1002','2027-09-30','Active'),
(3,'**** **** **** 1003','2029-01-31','Active'),
(4,'**** **** **** 1004','2026-06-30','Expired'),
(5,'**** **** **** 1005','2028-11-30','Blocked'),
(6,'**** **** **** 1006','2027-03-31','Active'),
(7,'**** **** **** 1007','2026-12-31','Active'),
(9,'**** **** **** 1009','2029-07-31','Active'),
(10,'**** **** **** 1010','2027-12-31','Blocked'),
(11,'**** **** **** 1011','2028-08-31','Active');

-- 10 fraud flags
INSERT INTO FraudFlag (TransactionID, Reason, FlaggedOn, Reviewed) VALUES
(3,'Repeated transfer activity','2026-12-03 10:05:00',FALSE),
(6,'Unusual transfer amount','2026-12-06 09:10:00',TRUE),
(7,'Withdrawal from frozen account','2026-12-07 16:05:00',FALSE),
(9,'High-value withdrawal pattern','2026-12-09 13:20:00',FALSE),
(10,'Transfer to a new destination','2026-12-10 15:35:00',TRUE),
(12,'Unusual transaction time','2026-12-12 17:15:00',FALSE),
(13,'Rapid repeated transfer','2026-12-13 08:35:00',FALSE),
(14,'Rapid repeated transfer','2026-12-13 08:40:00',FALSE),
(15,'Rapid repeated transfer','2026-12-13 08:45:00',FALSE),
(5,'Multiple withdrawals detected','2026-12-05 14:15:00',TRUE);

-- Verify row counts
SELECT 'Customer' AS TableName, COUNT(*) AS TotalRows FROM Customer
UNION ALL SELECT 'Branch', COUNT(*) FROM Branch
UNION ALL SELECT 'Account', COUNT(*) FROM Account
UNION ALL SELECT 'Transaction', COUNT(*) FROM `Transaction`
UNION ALL SELECT 'Card', COUNT(*) FROM Card
UNION ALL SELECT 'FraudFlag', COUNT(*) FROM FraudFlag;
