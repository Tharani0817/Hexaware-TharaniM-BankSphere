
# Set 01 – Bank Funds Transfer

## Objective

Implement reliable bank transfers using SQL Server transactions and MongoDB multi-document transactions.

## Task 1 – Funds Transfer

Implemented:
- BEGIN TRANSACTION
- COMMIT
- ROLLBACK
- TRY...CATCH
- THROW
- Balance validation
- Account status validation
- Source and destination validation

A successful transfer debits one account and credits another.

## Task 2 – Deliberate Failure

A deliberate error is generated after debit.

The transaction is rolled back, so both account balances remain unchanged.

## Task 3 – SAVEPOINT

SAVE TRANSACTION FeeSavepoint creates a rollback point.

The fee-posting operation is rolled back without removing the successful transfer when the transaction remains committable.

## Task 4 – CTE and Window Functions

Implemented:
- Common Table Expression
- ROW_NUMBER()
- LAG()
- SUM() OVER()

The statement displays transaction sequence and previous running movement.

## Task 5 – Transaction Isolation

### READ COMMITTED

Prevents reading uncommitted changes.

A transaction may see newly committed data when it performs a later read.

### SNAPSHOT

Reads a consistent version of committed data from the start of the transaction.

SQL Server uses row versioning.

### Two-session demonstration

Session A:

BEGIN TRANSACTION;
UPDATE dbo.Accounts SET balance = balance - 100
WHERE account_id = 101;

-- Keep transaction open.

Session B:

SET TRANSACTION ISOLATION LEVEL READ COMMITTED;
SELECT * FROM dbo.Accounts WHERE account_id = 101;

Under ordinary lock-based READ COMMITTED, Session B waits for Session A's write lock.

For SNAPSHOT:

ALTER DATABASE BankFundsDB
SET ALLOW_SNAPSHOT_ISOLATION ON;

Session B:

SET TRANSACTION ISOLATION LEVEL SNAPSHOT;
BEGIN TRANSACTION;

SELECT * FROM dbo.Accounts WHERE account_id = 101;

COMMIT;

SNAPSHOT can read the previously committed version without waiting for the uncommitted update.

## MongoDB Transaction

A session groups the debit, credit and transaction record into one atomic transaction.

Costs:
- Additional coordination.
- Transaction bookkeeping.
- Increased locking or conflict handling.
- Replica-set requirements.
- Possible performance overhead compared with single-document writes.

## Conclusion

The case study demonstrates atomic banking operations, partial rollback, statement reporting and transaction isolation.
