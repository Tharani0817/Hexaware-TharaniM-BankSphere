/*
 BankSphereDB - SQL Server 2019+
 File 02: Practice queries with expected results
 Run after File 01 in SQL Server Management Studio (SSMS).
*/
USE BankSphereDB;
GO

-- 1. Display all customers.
SELECT * FROM dbo.Customer ORDER BY CustomerID;
-- Expected: 10 rows.

-- 2. Customers whose first name starts with A.
SELECT * FROM dbo.Customer WHERE FirstName LIKE N'A%';
-- Expected: Arun Kumar and Asha R.

-- 3. Customers with more than one account.
SELECT c.CustomerID, c.FirstName, c.LastName, COUNT(a.AccountID) AS AccountCount
FROM dbo.Customer AS c
JOIN dbo.Account AS a ON a.CustomerID = c.CustomerID
GROUP BY c.CustomerID, c.FirstName, c.LastName
HAVING COUNT(a.AccountID) > 1;
-- Expected: Arun Kumar (2), Priya Sharma (2).

-- 4. Each account with its customer name.
SELECT a.AccountID, CONCAT(c.FirstName,N' ',c.LastName) AS CustomerName,
       a.AccountType, a.Balance, a.Status
FROM dbo.Account AS a
JOIN dbo.Customer AS c ON c.CustomerID = a.CustomerID
ORDER BY a.AccountID;
-- Expected: 12 rows.

-- 5. Active savings accounts.
SELECT * FROM dbo.Account
WHERE AccountType = N'Savings' AND Status = N'Active';
-- Expected AccountIDs: 1, 3, 7, 9, 11.

-- 6. Accounts with balance greater than 20000.
SELECT AccountID, CustomerID, Balance
FROM dbo.Account WHERE Balance > 20000
ORDER BY Balance DESC;
-- Expected AccountIDs: 11, 7, 3, 9, 1, 5.

-- 7. Total balance held across all accounts.
SELECT SUM(Balance) AS TotalBankBalance FROM dbo.Account;
-- Expected: 330500.00.

-- 8. Average account balance.
SELECT CAST(AVG(Balance) AS DECIMAL(15,2)) AS AverageBalance
FROM dbo.Account;
-- Expected: 27541.67.

-- 9. Count accounts by account type.
SELECT AccountType, COUNT(*) AS TotalAccounts
FROM dbo.Account GROUP BY AccountType;
-- Expected: Savings = 6, Checking = 6.

-- 10. Count accounts by status.
SELECT Status, COUNT(*) AS TotalAccounts
FROM dbo.Account GROUP BY Status;
-- Expected: Active = 10, Frozen = 1, Closed = 1.

-- 11. Transactions with customer details.
SELECT t.TransactionID, CONCAT(c.FirstName,N' ',c.LastName) AS CustomerName,
       t.TransactionType, t.Amount, t.TransactionDate
FROM dbo.[Transaction] AS t
JOIN dbo.Account AS a ON a.AccountID = t.AccountID
JOIN dbo.Customer AS c ON c.CustomerID = a.CustomerID
ORDER BY t.TransactionID;
-- Expected: 15 rows.

-- 12. Total deposited amount.
SELECT SUM(Amount) AS TotalDeposits
FROM dbo.[Transaction] WHERE TransactionType = N'Deposit';
-- Expected: 25000.00.

-- 13. Total withdrawn amount.
SELECT SUM(Amount) AS TotalWithdrawals
FROM dbo.[Transaction] WHERE TransactionType = N'Withdrawal';
-- Expected: 8500.00.

-- 14. Transactions above 2000.
SELECT * FROM dbo.[Transaction]
WHERE Amount > 2000 ORDER BY Amount DESC;
-- Expected: 5 rows.

-- 15. Monthly transaction volume.
SELECT YEAR(TransactionDate) AS TxnYear,
       MONTH(TransactionDate) AS TxnMonth,
       COUNT(*) AS TransactionCount,
       SUM(Amount) AS TotalTransactionAmount
FROM dbo.[Transaction]
GROUP BY YEAR(TransactionDate), MONTH(TransactionDate);
-- Expected: December 2026, 15 transactions, total 44750.00.

-- 16. Highest-value transaction.
SELECT TOP (1) *
FROM dbo.[Transaction]
ORDER BY Amount DESC, TransactionID;
-- Expected: TransactionID 4, Deposit, 10000.00.

-- 17. Customers who have never made a transaction.
SELECT c.CustomerID, c.FirstName, c.LastName
FROM dbo.Customer AS c
WHERE NOT EXISTS (
    SELECT 1
    FROM dbo.Account AS a
    JOIN dbo.[Transaction] AS t ON t.AccountID = a.AccountID
    WHERE a.CustomerID = c.CustomerID
);
-- Expected: CustomerIDs 8 (Nisha K) and 10 (Asha R).

-- 18. Cards with account and customer information.
SELECT cd.CardID, cd.CardNumberMasked, cd.ExpiryDate, cd.Status,
       a.AccountID, CONCAT(c.FirstName,N' ',c.LastName) AS CustomerName
FROM dbo.Card AS cd
JOIN dbo.Account AS a ON a.AccountID = cd.AccountID
JOIN dbo.Customer AS c ON c.CustomerID = a.CustomerID;
-- Expected: 10 rows.

-- 19. Blocked or expired cards.
SELECT * FROM dbo.Card WHERE Status IN (N'Blocked',N'Expired');
-- Expected: CardIDs 4, 5, 9.

-- 20. Cards expired as of today's SQL Server date.
SELECT * FROM dbo.Card WHERE ExpiryDate < CAST(GETDATE() AS DATE);
-- Expected depends on the date the query is executed.

-- 21. Unreviewed fraud flags.
SELECT FlagID, TransactionID, Reason, FlaggedOn
FROM dbo.FraudFlag WHERE Reviewed = 0;
-- Expected: 7 rows.

-- 22. Fraud flag count by review status.
SELECT Reviewed, COUNT(*) AS FlagCount
FROM dbo.FraudFlag GROUP BY Reviewed;
-- Expected: 0 = 7, 1 = 3.

-- 23. Fraud flags with customer and transaction details.
SELECT f.FlagID, CONCAT(c.FirstName,N' ',c.LastName) AS CustomerName,
       t.TransactionID, t.Amount, f.Reason, f.Reviewed
FROM dbo.FraudFlag AS f
JOIN dbo.[Transaction] AS t ON t.TransactionID = f.TransactionID
JOIN dbo.Account AS a ON a.AccountID = t.AccountID
JOIN dbo.Customer AS c ON c.CustomerID = a.CustomerID;
-- Expected: 10 rows.

-- 24. Customers whose combined account balance is above 50000.
SELECT c.CustomerID, c.FirstName, c.LastName,
       SUM(a.Balance) AS TotalBalance
FROM dbo.Customer AS c
JOIN dbo.Account AS a ON a.CustomerID = c.CustomerID
GROUP BY c.CustomerID, c.FirstName, c.LastName
HAVING SUM(a.Balance) > 50000;
-- Expected: Priya Sharma (54000), Divya S (60000), Asha R (72000).

-- 25. Top 3 customers by combined account balance.
SELECT TOP (3) c.CustomerID, c.FirstName, c.LastName,
       SUM(a.Balance) AS TotalBalance
FROM dbo.Customer AS c
JOIN dbo.Account AS a ON a.CustomerID = c.CustomerID
GROUP BY c.CustomerID, c.FirstName, c.LastName
ORDER BY TotalBalance DESC;
-- Expected: Asha R 72000; Divya S 60000; Priya Sharma 54000.

-- 26. Accounts without cards.
SELECT a.AccountID
FROM dbo.Account AS a
LEFT JOIN dbo.Card AS cd ON cd.AccountID = a.AccountID
WHERE cd.CardID IS NULL;
-- Expected: AccountIDs 8 and 12.

-- 27. Update a customer's email.
-- UPDATE dbo.Customer
-- SET Email = N'arun.kumar.new@mail.com'
-- WHERE CustomerID = 1;
-- Expected: 1 row affected. Uncomment only when you intend to modify sample data.

-- 28. Freeze an account.
-- UPDATE dbo.Account SET Status = N'Frozen' WHERE AccountID = 2;
-- Expected: 1 row affected. Uncomment only when you intend to modify sample data.

-- 29. Mark a fraud flag as reviewed.
-- UPDATE dbo.FraudFlag SET Reviewed = 1 WHERE FlagID = 1;
-- Expected: 1 row affected. Uncomment only when you intend to modify sample data.

-- 30. Delete a fraud flag.
-- DELETE FROM dbo.FraudFlag WHERE FlagID = 10;
-- Expected: 1 row deleted. Kept commented to protect sample data.

-- 31. Invalid negative balance: should fail the CHECK constraint.
-- UPDATE dbo.Account SET Balance = -100 WHERE AccountID = 1;

-- 32. Duplicate email: should fail the UNIQUE constraint.
-- INSERT INTO dbo.Customer (FirstName,LastName,Email,NationalID)
-- VALUES (N'Test',N'User',N'arun.kumar@mail.com',N'NID9999');

-- 33. Accounts with balances between 10000 and 30000.
SELECT * FROM dbo.Account WHERE Balance BETWEEN 10000 AND 30000;

-- 34. Format transaction amounts to two decimal places.
SELECT TransactionID, FORMAT(Amount, N'N2') AS FormattedAmount
FROM dbo.[Transaction];

-- 35. Number of transactions per account.
SELECT AccountID, COUNT(*) AS TransactionCount
FROM dbo.[Transaction]
GROUP BY AccountID ORDER BY AccountID;

-- 36. Customers with frozen or closed accounts.
SELECT DISTINCT c.CustomerID, c.FirstName, c.LastName, a.Status
FROM dbo.Customer AS c
JOIN dbo.Account AS a ON a.CustomerID = c.CustomerID
WHERE a.Status IN (N'Frozen',N'Closed');

-- 37. Repeated transfers from the same account within 10 minutes.
SELECT t1.AccountID, t1.TransactionID AS FirstTxn,
       t2.TransactionID AS NextTxn,
       t1.TransactionDate, t2.TransactionDate
FROM dbo.[Transaction] AS t1
JOIN dbo.[Transaction] AS t2
  ON t1.AccountID = t2.AccountID
 AND t2.TransactionID > t1.TransactionID
 AND t1.TransactionType = N'Transfer'
 AND t2.TransactionType = N'Transfer'
 AND DATEDIFF(MINUTE,t1.TransactionDate,t2.TransactionDate) BETWEEN 0 AND 10;
-- Expected: transfer pair 14 and 15 from AccountID 1.

-- 38. Account statement for AccountID 1 during December 2026.
SELECT TransactionID, TransactionType, Amount, TransactionDate
FROM dbo.[Transaction]
WHERE AccountID = 1
  AND TransactionDate >= '2026-12-01'
  AND TransactionDate < '2027-01-01'
ORDER BY TransactionDate;
-- Expected: 4 rows (TransactionIDs 1, 2, 14, 15).

-- 39. Customer with the most transactions.
SELECT TOP (1) c.CustomerID, c.FirstName, c.LastName,
       COUNT(t.TransactionID) AS TxnCount
FROM dbo.Customer AS c
JOIN dbo.Account AS a ON a.CustomerID = c.CustomerID
JOIN dbo.[Transaction] AS t ON t.AccountID = a.AccountID
GROUP BY c.CustomerID, c.FirstName, c.LastName
ORDER BY COUNT(t.TransactionID) DESC, c.CustomerID;
-- Expected: Arun Kumar, 4 transactions.

-- 40. Show each transaction and its account owner.
SELECT t.TransactionID, t.AccountID, c.CustomerID,
       CONCAT(c.FirstName,N' ',c.LastName) AS AccountOwner
FROM dbo.[Transaction] AS t
JOIN dbo.Account AS a ON a.AccountID = t.AccountID
JOIN dbo.Customer AS c ON c.CustomerID = a.CustomerID
ORDER BY t.TransactionID;
GO
