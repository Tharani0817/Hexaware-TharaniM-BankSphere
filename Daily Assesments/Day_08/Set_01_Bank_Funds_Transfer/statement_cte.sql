
-- =====================================================
-- HEXAWARE DAY 08
-- SET 01: MONTHLY ACCOUNT STATEMENT
-- =====================================================

DECLARE @AccountID INT = 101;
DECLARE @StatementMonth DATE = '2026-12-01';

WITH MonthlyTransactions AS
(
    SELECT
        transaction_id,
        from_account,
        to_account,
        amount,
        transaction_date,
        transaction_type,

        CASE
            WHEN to_account = @AccountID THEN amount
            WHEN from_account = @AccountID THEN -amount
        END AS transaction_change

    FROM dbo.Transactions
    WHERE
        from_account = @AccountID
        OR to_account = @AccountID
),
StatementCTE AS
(
    SELECT
        transaction_id,
        transaction_date,
        transaction_type,
        transaction_change,

        ROW_NUMBER() OVER
        (
            ORDER BY transaction_date, transaction_id
        ) AS transaction_number,

        SUM(transaction_change) OVER
        (
            ORDER BY transaction_date, transaction_id
            ROWS BETWEEN UNBOUNDED PRECEDING
            AND CURRENT ROW
        ) AS net_transaction_balance

    FROM MonthlyTransactions
    WHERE transaction_date >= @StatementMonth
      AND transaction_date < DATEADD(MONTH, 1, @StatementMonth)
)
SELECT
    transaction_id,
    transaction_number,
    transaction_date,
    transaction_type,
    transaction_change,
    LAG(net_transaction_balance, 1, 0) OVER
    (
        ORDER BY transaction_number
    ) AS previous_balance,

    net_transaction_balance AS current_balance

FROM StatementCTE
ORDER BY transaction_number;
GO
