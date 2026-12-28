-- BankSphereDB | MySQL 8
-- File 2: practice_queries_with_expected_answers.sql
USE BankSphereDB;

-- 1. Display all customers
SELECT * FROM Customer ORDER BY CustomerID;
-- Expected: 10 rows.

-- 2. Display customers whose first name starts with A
SELECT * FROM Customer WHERE FirstName LIKE 'A%';
-- Expected: Arun Kumar and Asha R.

-- 3. Find customers with more than one account
SELECT c.CustomerID, c.FirstName, c.LastName, COUNT(a.AccountID) AS AccountCount
FROM Customer c JOIN Account a ON a.CustomerID = c.CustomerID
GROUP BY c.CustomerID, c.FirstName, c.LastName
HAVING COUNT(a.AccountID) > 1;
-- Expected: Arun Kumar (2), Priya Sharma (2).

-- 4. Display each account with its customer name
SELECT a.AccountID, CONCAT(c.FirstName,' ',c.LastName) AS CustomerName,
       a.AccountType, a.Balance, a.Status
FROM Account a JOIN Customer c ON c.CustomerID = a.CustomerID
ORDER BY a.AccountID;
-- Expected: 12 rows.

-- 5. Find all active savings accounts
SELECT * FROM Account
WHERE AccountType = 'Savings' AND Status = 'Active';
-- Expected AccountIDs: 1, 3, 7, 9, 11.

-- 6. Find accounts with balance greater than 20000
SELECT AccountID, CustomerID, Balance FROM Account
WHERE Balance > 20000 ORDER BY Balance DESC;
-- Expected: AccountIDs 11, 7, 3, 9, 1, 5 (descending balance).

-- 7. Calculate total balance held by the bank
SELECT SUM(Balance) AS TotalBankBalance FROM Account;
-- Expected: 330500.00

-- 8. Find average account balance
SELECT ROUND(AVG(Balance),2) AS AverageBalance FROM Account;
-- Expected: 27541.67

-- 9. Count accounts by account type
SELECT AccountType, COUNT(*) AS TotalAccounts
FROM Account GROUP BY AccountType;
-- Expected: Savings = 6, Checking = 6.

-- 10. Count accounts by status
SELECT Status, COUNT(*) AS TotalAccounts
FROM Account GROUP BY Status;
-- Expected: Active = 10, Frozen = 1, Closed = 1.

-- 11. Display transactions with customer details
SELECT t.TransactionID, CONCAT(c.FirstName,' ',c.LastName) AS CustomerName,
       t.TransactionType, t.Amount, t.TransactionDate
FROM `Transaction` t
JOIN Account a ON a.AccountID = t.AccountID
JOIN Customer c ON c.CustomerID = a.CustomerID
ORDER BY t.TransactionID;
-- Expected: 15 rows.

-- 12. Find total amount deposited
SELECT SUM(Amount) AS TotalDeposits
FROM `Transaction` WHERE TransactionType = 'Deposit';
-- Expected: 25000.00

-- 13. Find total withdrawals
SELECT SUM(Amount) AS TotalWithdrawals
FROM `Transaction` WHERE TransactionType = 'Withdrawal';
-- Expected: 8500.00

-- 14. Find transactions above 2000
SELECT * FROM `Transaction` WHERE Amount > 2000 ORDER BY Amount DESC;
-- Expected: 5 rows (5000, 10000, 2500, 3000, 7000).

-- 15. Find monthly transaction volume (count and amount)
SELECT YEAR(TransactionDate) AS TxnYear,
       MONTH(TransactionDate) AS TxnMonth,
       COUNT(*) AS TransactionCount,
       SUM(Amount) AS TotalTransactionAmount
FROM `Transaction`
GROUP BY YEAR(TransactionDate), MONTH(TransactionDate);
-- Expected: December 2026, 15 transactions, total 44750.00.

-- 16. Find the highest-value transaction
SELECT * FROM `Transaction`
WHERE Amount = (SELECT MAX(Amount) FROM `Transaction`);
-- Expected: TransactionID 4, Deposit, 10000.00.

-- 17. Find customers who have never made a transaction
SELECT c.CustomerID, c.FirstName, c.LastName
FROM Customer c
WHERE NOT EXISTS (
    SELECT 1 FROM Account a
    JOIN `Transaction` t ON t.AccountID = a.AccountID
    WHERE a.CustomerID = c.CustomerID
);
-- Expected: CustomerIDs 8 (Nisha K) and 10 (Asha R).

-- 18. Display cards with account and customer information
SELECT cd.CardID, cd.CardNumberMasked, cd.ExpiryDate, cd.Status,
       a.AccountID, CONCAT(c.FirstName,' ',c.LastName) AS CustomerName
FROM Card cd
JOIN Account a ON a.AccountID = cd.AccountID
JOIN Customer c ON c.CustomerID = a.CustomerID;
-- Expected: 10 rows.

-- 19. Find blocked or expired cards
SELECT * FROM Card WHERE Status IN ('Blocked','Expired');
-- Expected: CardIDs 4, 5, 9.

-- 20. Find cards that are expired based on today's date
SELECT * FROM Card WHERE ExpiryDate < CURDATE();
-- Expected depends on the date the query is executed.

-- 21. List unreviewed fraud flags
SELECT f.FlagID, f.TransactionID, f.Reason, f.FlaggedOn
FROM FraudFlag f WHERE f.Reviewed = FALSE;
-- Expected: 7 rows.

-- 22. Count fraud flags by review status
SELECT Reviewed, COUNT(*) AS FlagCount
FROM FraudFlag GROUP BY Reviewed;
-- Expected: FALSE = 7, TRUE = 3.

-- 23. Display fraud flags with customer and transaction details
SELECT f.FlagID, CONCAT(c.FirstName,' ',c.LastName) AS CustomerName,
       t.TransactionID, t.Amount, f.Reason, f.Reviewed
FROM FraudFlag f
JOIN `Transaction` t ON t.TransactionID = f.TransactionID
JOIN Account a ON a.AccountID = t.AccountID
JOIN Customer c ON c.CustomerID = a.CustomerID;
-- Expected: 10 rows.

-- 24. Find customers whose total account balance is above 50000
SELECT c.CustomerID, c.FirstName, c.LastName, SUM(a.Balance) AS TotalBalance
FROM Customer c JOIN Account a ON a.CustomerID = c.CustomerID
GROUP BY c.CustomerID, c.FirstName, c.LastName
HAVING SUM(a.Balance) > 50000;
-- Expected: Priya Sharma (54000), Divya S (60000), Asha R (72000).

-- 25. Find the top 3 customers by total account balance
SELECT c.CustomerID, c.FirstName, c.LastName, SUM(a.Balance) AS TotalBalance
FROM Customer c JOIN Account a ON a.CustomerID = c.CustomerID
GROUP BY c.CustomerID, c.FirstName, c.LastName
ORDER BY TotalBalance DESC LIMIT 3;
-- Expected: Asha R 72000; Divya S 60000; Priya Sharma 54000.

-- 26. Find accounts with no cards
SELECT a.AccountID FROM Account a
LEFT JOIN Card cd ON cd.AccountID = a.AccountID
WHERE cd.CardID IS NULL;
-- Expected: AccountIDs 8 and 12.

-- 27. Update a customer's email
UPDATE Customer
SET Email = 'arun.kumar.new@mail.com'
WHERE CustomerID = 1;
-- Expected: 1 row affected. (Run only when you intend to modify sample data.)

-- 28. Freeze an account
UPDATE Account SET Status = 'Frozen' WHERE AccountID = 2;
-- Expected: 1 row affected. (Run only when you intend to modify sample data.)

-- 29. Mark a fraud flag as reviewed
UPDATE FraudFlag SET Reviewed = TRUE WHERE FlagID = 1;
-- Expected: 1 row affected. (Run only when you intend to modify sample data.)

-- 30. Delete a fraud flag
-- DELETE FROM FraudFlag WHERE FlagID = 10;
-- Expected: 1 row deleted. Kept commented to protect sample data.

-- 31. Attempt an invalid negative balance (should fail CHECK constraint)
-- UPDATE Account SET Balance = -100 WHERE AccountID = 1;

-- 32. Attempt duplicate email (should fail UNIQUE constraint)
-- INSERT INTO Customer (FirstName,LastName,Email,NationalID)
-- VALUES ('Test','User','arun.kumar@mail.com','NID9999');

-- 33. Find accounts with balances between 10000 and 30000
SELECT * FROM Account WHERE Balance BETWEEN 10000 AND 30000;

-- 34. Display transaction amounts rounded and formatted
SELECT TransactionID, FORMAT(Amount,2) AS FormattedAmount
FROM `Transaction`;

-- 35. Find the number of transactions per account
SELECT AccountID, COUNT(*) AS TransactionCount
FROM `Transaction` GROUP BY AccountID ORDER BY AccountID;

-- 36. Find customers with accounts in Frozen or Closed status
SELECT DISTINCT c.CustomerID, c.FirstName, c.LastName, a.Status
FROM Customer c JOIN Account a ON a.CustomerID = c.CustomerID
WHERE a.Status IN ('Frozen','Closed');

-- 37. Find repeated rapid transfers (same source account within 10 minutes)
SELECT t1.AccountID, t1.TransactionID AS FirstTxn,
       t2.TransactionID AS NextTxn, t1.TransactionDate, t2.TransactionDate
FROM `Transaction` t1
JOIN `Transaction` t2
  ON t1.AccountID = t2.AccountID
 AND t2.TransactionID > t1.TransactionID
 AND t1.TransactionType = 'Transfer'
 AND t2.TransactionType = 'Transfer'
 AND TIMESTAMPDIFF(MINUTE,t1.TransactionDate,t2.TransactionDate) BETWEEN 0 AND 10;
-- Expected: repeated transfer pairs from AccountID 1 (transactions 14 and 15,
-- and transaction 3 is a transfer from AccountID 2, not AccountID 1).

-- 38. Generate a simple account statement for AccountID 1
SELECT TransactionID, TransactionType, Amount, TransactionDate
FROM `Transaction`
WHERE AccountID = 1
  AND TransactionDate >= '2026-12-01'
  AND TransactionDate < '2027-01-01'
ORDER BY TransactionDate;
-- Expected: 4 rows (transactions 1, 2, 14, 15).

-- 39. Find the customer with the most transactions
SELECT c.CustomerID, c.FirstName, c.LastName, COUNT(t.TransactionID) AS TxnCount
FROM Customer c
JOIN Account a ON a.CustomerID = c.CustomerID
JOIN `Transaction` t ON t.AccountID = a.AccountID
GROUP BY c.CustomerID, c.FirstName, c.LastName
ORDER BY TxnCount DESC LIMIT 1;
-- Expected: Arun Kumar, 4 transactions.

-- 40. Check referential relationships: each transaction's account and owner
SELECT t.TransactionID, t.AccountID, c.CustomerID,
       CONCAT(c.FirstName,' ',c.LastName) AS AccountOwner
FROM `Transaction` t
JOIN Account a ON a.AccountID = t.AccountID
JOIN Customer c ON c.CustomerID = a.CustomerID
ORDER BY t.TransactionID;
