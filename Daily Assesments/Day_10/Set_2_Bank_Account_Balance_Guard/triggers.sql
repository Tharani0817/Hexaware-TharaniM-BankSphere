-- Set 2: Audit INSERT, UPDATE and DELETE on account transactions.
CREATE OR ALTER TRIGGER dbo.trg_AccountTransaction_Audit
ON dbo.AccountTransaction
AFTER INSERT, UPDATE, DELETE
AS
BEGIN
    SET NOCOUNT ON;

    -- INSERT rows: present in inserted but not deleted.
    INSERT INTO dbo.AccountTransactionAudit
        (TransactionID,ActionType,OldAccountID,NewAccountID,OldAmount,NewAmount,ChangedBy,ChangedAt)
    SELECT i.TransactionID,'INSERT',NULL,i.AccountID,NULL,i.Amount,ORIGINAL_LOGIN(),SYSDATETIME()
    FROM inserted i
    LEFT JOIN deleted d ON d.TransactionID=i.TransactionID
    WHERE d.TransactionID IS NULL;

    -- DELETE rows: present in deleted but not inserted.
    INSERT INTO dbo.AccountTransactionAudit
        (TransactionID,ActionType,OldAccountID,NewAccountID,OldAmount,NewAmount,ChangedBy,ChangedAt)
    SELECT d.TransactionID,'DELETE',d.AccountID,NULL,d.Amount,NULL,ORIGINAL_LOGIN(),SYSDATETIME()
    FROM deleted d
    LEFT JOIN inserted i ON i.TransactionID=d.TransactionID
    WHERE i.TransactionID IS NULL;

    -- UPDATE rows: present in both logical tables.
    INSERT INTO dbo.AccountTransactionAudit
        (TransactionID,ActionType,OldAccountID,NewAccountID,OldAmount,NewAmount,ChangedBy,ChangedAt)
    SELECT i.TransactionID,'UPDATE',d.AccountID,i.AccountID,d.Amount,i.Amount,ORIGINAL_LOGIN(),SYSDATETIME()
    FROM inserted i
    INNER JOIN deleted d ON d.TransactionID=i.TransactionID;
END;
GO

CREATE OR ALTER VIEW dbo.vw_accounts
AS
SELECT AccountID,AccountHolder,AccountType,Balance
FROM dbo.Accounts;
GO

-- INSTEAD OF UPDATE guard on the view. The statement is rejected if any
-- affected savings account would have a negative balance.
CREATE OR ALTER TRIGGER dbo.trg_vw_accounts_NoNegativeSavings
ON dbo.vw_accounts
INSTEAD OF UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    IF EXISTS (
        SELECT 1 FROM inserted i
        WHERE i.AccountType='Savings' AND i.Balance < 0
    )
        THROW 52001, 'Savings account balance cannot be negative. No account rows were updated.', 1;

    UPDATE a
    SET a.AccountHolder=i.AccountHolder,
        a.AccountType=i.AccountType,
        a.Balance=i.Balance
    FROM dbo.Accounts a
    INNER JOIN inserted i ON i.AccountID=a.AccountID;
END;
GO

-- Demonstration of nested-trigger setting (does not enable recursive self-firing).
SELECT name, is_disabled, is_instead_of_trigger
FROM sys.triggers
WHERE parent_id IN (OBJECT_ID('dbo.AccountTransaction'),OBJECT_ID('dbo.vw_accounts'));
GO
