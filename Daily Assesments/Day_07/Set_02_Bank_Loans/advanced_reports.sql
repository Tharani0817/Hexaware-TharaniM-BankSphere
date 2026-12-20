
-- =====================================================
-- HEXAWARE DAY 07
-- SET 02: BANK LOAN PORTFOLIO
-- SQL SERVER 2025
-- =====================================================

-- Q1. LOANS OVERDUE BY MORE THAN THREE INSTALMENTS

SELECT
    l.loan_id,
    c.customer_name,
    l.instalments_due
FROM loans l
INNER JOIN customers c
    ON l.customer_id = c.customer_id
WHERE l.instalments_due > 3;
GO

-- Q2. CUSTOMERS WITH LOANS IN MORE THAN ONE BRANCH

SELECT
    c.customer_id,
    c.customer_name,
    COUNT(DISTINCT l.branch_id) AS branch_count
FROM customers c
INNER JOIN loans l
    ON c.customer_id = l.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(DISTINCT l.branch_id) > 1;
GO

-- Q3. GUARANTORS WHO ARE ALSO BORROWERS
-- SELF JOIN

SELECT
    g.customer_id AS guarantor_id,
    guarantor.customer_name AS guarantor_name,
    g.borrower_id,
    borrower.customer_name AS borrower_name
FROM guarantors g
INNER JOIN customers guarantor
    ON g.customer_id = guarantor.customer_id
INNER JOIN customers borrower
    ON g.borrower_id = borrower.customer_id;
GO

-- Q4. BRANCHES WITH NO LOANS
-- LEFT JOIN

SELECT
    b.branch_id,
    b.branch_name
FROM branches b
LEFT JOIN loans l
    ON b.branch_id = l.branch_id
WHERE l.loan_id IS NULL;
GO

-- Q5. CUSTOMERS WITH TOTAL LOAN EXPOSURE
-- ABOVE THEIR BRANCH AVERAGE
-- CORRELATED SUBQUERY

SELECT
    c.customer_id,
    c.customer_name,
    SUM(l.loan_amount) AS total_exposure
FROM customers c
INNER JOIN loans l
    ON c.customer_id = l.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING SUM(l.loan_amount) >
(
    SELECT AVG(branch_exposure)
    FROM
    (
        SELECT
            SUM(l2.loan_amount) AS branch_exposure
        FROM loans l2
        WHERE l2.branch_id IN
        (
            SELECT l3.branch_id
            FROM loans l3
            WHERE l3.customer_id = c.customer_id
        )
        GROUP BY l2.branch_id
    ) AS BranchAverages
);
GO

-- Q6. CUSTOMERS WITH A LOAN BUT NO REPAYMENT
-- IN THE LAST 60 DAYS

SELECT DISTINCT
    c.customer_id,
    c.customer_name
FROM customers c
WHERE EXISTS
(
    SELECT 1
    FROM loans l
    WHERE l.customer_id = c.customer_id
)
AND NOT EXISTS
(
    SELECT 1
    FROM loans l
    INNER JOIN repayments r
        ON l.loan_id = r.loan_id
    WHERE l.customer_id = c.customer_id
    AND r.repayment_date >= DATEADD(DAY, -60, GETDATE())
);
GO

-- Q7. BRANCHES WHOSE MAXIMUM LOAN
-- EXCEEDS BANK-WIDE AVERAGE OF BRANCH MAXIMUMS

SELECT
    b.branch_id,
    b.branch_name,
    MAX(l.loan_amount) AS maximum_loan
FROM branches b
INNER JOIN loans l
    ON b.branch_id = l.branch_id
GROUP BY b.branch_id, b.branch_name
HAVING MAX(l.loan_amount) >
(
    SELECT AVG(branch_maximum)
    FROM
    (
        SELECT
            MAX(loan_amount) AS branch_maximum
        FROM loans
        GROUP BY branch_id
    ) AS BranchMaximums
);
GO

-- Q8. CUSTOMERS WITH LOANS ABOVE THE OVERALL
-- AVERAGE LOAN AMOUNT (UNCORRELATED SUBQUERY)

SELECT DISTINCT
    c.customer_id,
    c.customer_name
FROM customers c
INNER JOIN loans l
    ON c.customer_id = l.customer_id
WHERE l.loan_amount >
(
    SELECT AVG(loan_amount)
    FROM loans
);
GO

-- Q9. BRANCHES WITH AT LEAST ONE LOAN
-- EXISTS

SELECT
    b.branch_id,
    b.branch_name
FROM branches b
WHERE EXISTS
(
    SELECT 1
    FROM loans l
    WHERE l.branch_id = b.branch_id
);
GO

-- Q10. LOANS WITH THEIR MOST RECENT REPAYMENT

SELECT
    l.loan_id,
    l.customer_id,
    r.repayment_date,
    r.amount
FROM loans l
LEFT JOIN repayments r
    ON r.loan_id = l.loan_id
WHERE r.repayment_date =
(
    SELECT MAX(r2.repayment_date)
    FROM repayments r2
    WHERE r2.loan_id = l.loan_id
);
GO

-- =====================================================
-- TASK 2: CORRELATED VS UNCORRELATED
-- =====================================================

-- UNCORRELATED SUBQUERY

SELECT *
FROM loans
WHERE loan_amount >
(
    SELECT AVG(loan_amount)
    FROM loans
);
GO

-- CORRELATED SUBQUERY
-- Loan amount greater than its branch average

SELECT
    l.loan_id,
    l.branch_id,
    l.loan_amount
FROM loans l
WHERE l.loan_amount >
(
    SELECT AVG(l2.loan_amount)
    FROM loans l2
    WHERE l2.branch_id = l.branch_id
);
GO

-- =====================================================
-- TASK 3: EXISTS AND NOT EXISTS
-- =====================================================

SELECT
    c.customer_id,
    c.customer_name
FROM customers c
WHERE EXISTS
(
    SELECT 1
    FROM loans l
    WHERE l.customer_id = c.customer_id
)
AND NOT EXISTS
(
    SELECT 1
    FROM loans l
    INNER JOIN repayments r
        ON l.loan_id = r.loan_id
    WHERE l.customer_id = c.customer_id
    AND r.repayment_date >= DATEADD(DAY, -60, GETDATE())
);
GO

PRINT 'Bank loan reporting completed.';
GO
