
-- =====================================================
-- HEXAWARE DAY 08
-- SET 01: BANK FUNDS TRANSFER
-- SQL SERVER 2025
-- =====================================================

-- SAMPLE DATABASE TABLES

IF OBJECT_ID('dbo.Transactions', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.Transactions
    (
        transaction_id INT IDENTITY(1,1) PRIMARY KEY,
        from_account INT NOT NULL,
        to_account INT NOT NULL,
        amount DECIMAL(12,2) NOT NULL,
        transaction_date DATETIME2 DEFAULT SYSDATETIME(),
        transaction_type VARCHAR(30) NOT NULL
    );
END;
GO

IF OBJECT_ID('dbo.Accounts', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.Accounts
    (
        account_id INT PRIMARY KEY,
        account_holder VARCHAR(100) NOT NULL,
        balance DECIMAL(12,2) NOT NULL,
        account_status VARCHAR(20) NOT NULL,
        CONSTRAINT CK_Account_Balance CHECK (balance >= 0),
        CONSTRAINT CK_Account_Status
            CHECK (account_status IN ('Active','Blocked'))
    );
END;
GO

-- SAMPLE DATA

IF NOT EXISTS (SELECT 1 FROM dbo.Accounts)
BEGIN
    INSERT INTO dbo.Accounts
    VALUES
    (101, 'Arun', 10000, 'Active'),
    (102, 'Priya', 5000, 'Active'),
    (103, 'Kumar', 3000, 'Blocked');
END;
GO

-- =====================================================
-- TASK 1: SAFE FUNDS TRANSFER
-- =====================================================

DECLARE
    @FromAccount INT = 101,
    @ToAccount INT = 102,
    @Amount DECIMAL(12,2) = 2000,
    @Balance DECIMAL(12,2),
    @FromStatus VARCHAR(20),
    @ToStatus VARCHAR(20);

BEGIN TRY

    BEGIN TRANSACTION;

    IF @Amount <= 0
        THROW 50001, 'Transfer amount must be positive.', 1;

    IF @FromAccount = @ToAccount
        THROW 50002, 'Source and destination must differ.', 1;

    SELECT
        @Balance = balance,
        @FromStatus = account_status
    FROM dbo.Accounts WITH (UPDLOCK, HOLDLOCK)
    WHERE account_id = @FromAccount;

    IF @Balance IS NULL
        THROW 50003, 'Source account does not exist.', 1;

    IF @FromStatus <> 'Active'
        THROW 50004, 'Source account is not active.', 1;

    SELECT @ToStatus = account_status
    FROM dbo.Accounts WITH (UPDLOCK, HOLDLOCK)
    WHERE account_id = @ToAccount;

    IF @ToStatus IS NULL
        THROW 50005, 'Destination account does not exist.', 1;

    IF @ToStatus <> 'Active'
        THROW 50006, 'Destination account is not active.', 1;

    IF @Balance < @Amount
        THROW 50007, 'Insufficient balance.', 1;

    UPDATE dbo.Accounts
    SET balance = balance - @Amount
    WHERE account_id = @FromAccount;

    UPDATE dbo.Accounts
    SET balance = balance + @Amount
    WHERE account_id = @ToAccount;

    INSERT INTO dbo.Transactions
    (
        from_account,
        to_account,
        amount,
        transaction_type
    )
    VALUES
    (
        @FromAccount,
        @ToAccount,
        @Amount,
        'Transfer'
    );

    COMMIT TRANSACTION;

    PRINT 'Transfer completed successfully.';

END TRY
BEGIN CATCH

    IF XACT_STATE() <> 0
        ROLLBACK TRANSACTION;

    PRINT ERROR_MESSAGE();

END CATCH;
GO

-- =====================================================
-- TASK 2: DELIBERATE FAILURE AND ROLLBACK
-- =====================================================

-- The debit occurs, then an error is deliberately raised.
-- Both balances must remain unchanged.

SELECT * FROM dbo.Accounts
WHERE account_id IN (101,102);
GO

BEGIN TRY

    BEGIN TRANSACTION;

    UPDATE dbo.Accounts
    SET balance = balance - 1000
    WHERE account_id = 101;

    THROW 50010, 'Deliberate failure after debit.', 1;

    UPDATE dbo.Accounts
    SET balance = balance + 1000
    WHERE account_id = 102;

    COMMIT TRANSACTION;

END TRY
BEGIN CATCH

    IF XACT_STATE() <> 0
        ROLLBACK TRANSACTION;

    PRINT 'Rollback executed: ' + ERROR_MESSAGE();

END CATCH;
GO

-- Verify that balances remain unchanged.

SELECT * FROM dbo.Accounts
WHERE account_id IN (101,102);
GO

-- =====================================================
-- TASK 3: SAVEPOINT
-- ROLLBACK ONLY FEE POSTING
-- =====================================================

BEGIN TRY

    BEGIN TRANSACTION;

    -- Main transfer

    UPDATE dbo.Accounts
    SET balance = balance - 1000
    WHERE account_id = 101
    AND account_status = 'Active'
    AND balance >= 1000;

    IF @@ROWCOUNT <> 1
        THROW 50011, 'Unable to debit source account.', 1;

    UPDATE dbo.Accounts
    SET balance = balance + 1000
    WHERE account_id = 102
    AND account_status = 'Active';

    IF @@ROWCOUNT <> 1
        THROW 50012, 'Unable to credit destination account.', 1;

    INSERT INTO dbo.Transactions
    (from_account, to_account, amount, transaction_type)
    VALUES
    (101,102,1000,'Transfer');

    -- SAVEPOINT before fee posting

    SAVE TRANSACTION FeeSavepoint;

    -- Simulate fee posting

    UPDATE dbo.Accounts
    SET balance = balance - 50
    WHERE account_id = 101;

    -- Simulate fee-posting failure

    IF 1 = 1
        THROW 50013, 'Fee posting failed.', 1;

    COMMIT TRANSACTION;

END TRY
BEGIN CATCH

    IF XACT_STATE() = 1
    BEGIN
        ROLLBACK TRANSACTION FeeSavepoint;
        COMMIT TRANSACTION;

        PRINT 'Fee rolled back; main transfer retained.';
    END
    ELSE
    BEGIN
        IF XACT_STATE() <> 0
            ROLLBACK TRANSACTION;

        PRINT 'Entire transfer rolled back.';
    END

    PRINT ERROR_MESSAGE();

END CATCH;
GO

-- FINAL BALANCE CHECK

SELECT * FROM dbo.Accounts
ORDER BY account_id;
GO
