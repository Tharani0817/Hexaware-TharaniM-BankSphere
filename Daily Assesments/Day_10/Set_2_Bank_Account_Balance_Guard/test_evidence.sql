-- Set 2 tests. Run the negative-balance batch separately; it intentionally throws.

-- Test 1: INSERT audit.
INSERT INTO dbo.AccountTransaction(AccountID,Amount,TransactionType)
VALUES (101,250,'Deposit');
SELECT TOP (10) * FROM dbo.AccountTransactionAudit ORDER BY AuditID DESC;

-- Test 2: UPDATE audit.
UPDATE dbo.AccountTransaction SET Amount=275 WHERE TransactionID=3;
SELECT TOP (10) * FROM dbo.AccountTransactionAudit ORDER BY AuditID DESC;

-- Test 3: DELETE audit.
DELETE FROM dbo.AccountTransaction WHERE TransactionID=3;
SELECT TOP (10) * FROM dbo.AccountTransactionAudit ORDER BY AuditID DESC;

-- Test 4: five-account batch with one savings account going negative.
-- Expected: THROW and the entire UPDATE statement is rejected; all five balances remain unchanged.
UPDATE dbo.vw_accounts
SET Balance = CASE AccountID
    WHEN 101 THEN 5100
    WHEN 102 THEN 3200
    WHEN 103 THEN 2600
    WHEN 104 THEN 7100
    WHEN 105 THEN -10
END
WHERE AccountID IN (101,102,103,104,105);

-- Verify after running the failing statement separately.
SELECT * FROM dbo.Accounts ORDER BY AccountID;
GO

-- Nested / recursive trigger notes:
-- Nested triggers are controlled at server level with the 'nested triggers' option.
-- Direct recursive AFTER triggers are controlled with RECURSIVE_TRIGGERS at database level.
-- Avoid trigger cycles and use a predicate that ensures only meaningful changes are processed.
-- Example inspection:
SELECT name, value_in_use
FROM sys.configurations
WHERE name='nested triggers';
SELECT name, is_recursive_triggers_on
FROM sys.databases
WHERE database_id=DB_ID();
GO
