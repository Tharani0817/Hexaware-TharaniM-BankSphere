
-- =====================================================
-- HEXAWARE DAY 06
-- SET 03: TELECOM USAGE AND BILLING REPORTING
-- SQL SERVER 2025
-- =====================================================

-- REPORT 1: TOTAL CALL MINUTES PER PLAN

SELECT
    p.plan_id,
    p.plan_name,
    SUM(cr.duration_minutes) AS total_call_minutes
FROM plans p
INNER JOIN subscribers s
    ON p.plan_id = s.plan_id
INNER JOIN call_records cr
    ON s.subscriber_id = cr.subscriber_id
GROUP BY p.plan_id, p.plan_name
ORDER BY total_call_minutes DESC;
GO

-- REPORT 2: SUBSCRIBERS EXCEEDING DATA LIMIT

WITH SubscriberUsage AS
(
    SELECT
        s.subscriber_id,
        s.subscriber_name,
        p.plan_name,
        p.data_limit_gb,
        ISNULL(SUM(u.data_used_gb), 0) AS total_data_used
    FROM subscribers s
    INNER JOIN plans p
        ON s.plan_id = p.plan_id
    LEFT JOIN usage_records u
        ON s.subscriber_id = u.subscriber_id
    GROUP BY
        s.subscriber_id,
        s.subscriber_name,
        p.plan_name,
        p.data_limit_gb
)
SELECT *
FROM SubscriberUsage
WHERE total_data_used > data_limit_gb;
GO

-- REPORT 3: MONTH-WISE REVENUE

SELECT
    YEAR(invoice_date) AS revenue_year,
    MONTH(invoice_date) AS revenue_month,
    SUM(amount) AS monthly_revenue
FROM invoices
WHERE payment_status = 'Paid'
GROUP BY YEAR(invoice_date), MONTH(invoice_date)
ORDER BY revenue_year, revenue_month;
GO

-- REPORT 4: INVOICES OVERDUE BY MORE THAN 15 DAYS

SELECT
    invoice_id,
    invoice_number,
    subscriber_id,
    due_date,
    amount,
    DATEDIFF(DAY, due_date, GETDATE()) AS overdue_days
FROM invoices
WHERE payment_status <> 'Paid'
AND due_date < DATEADD(
    DAY, -15, CAST(GETDATE() AS DATE)
);
GO

-- REPORT 5: SUBSCRIBERS WITH NO USAGE

SELECT
    s.subscriber_id,
    s.subscriber_name
FROM subscribers s
LEFT JOIN usage_records u
    ON s.subscriber_id = u.subscriber_id
WHERE u.usage_id IS NULL;
GO

-- REPORT 6: AVERAGE REVENUE PER USER BY CIRCLE

WITH SubscriberRevenue AS
(
    SELECT
        s.subscriber_id,
        s.circle,
        ISNULL(SUM(i.amount), 0) AS total_revenue
    FROM subscribers s
    LEFT JOIN invoices i
        ON s.subscriber_id = i.subscriber_id
        AND i.payment_status = 'Paid'
    GROUP BY s.subscriber_id, s.circle
)
SELECT
    circle,
    ROUND(AVG(total_revenue), 2) AS arpu
FROM SubscriberRevenue
GROUP BY circle
ORDER BY arpu DESC;
GO

-- REPORT 7: PLAN POPULARITY

SELECT
    p.plan_id,
    p.plan_name,
    COUNT(s.subscriber_id) AS subscriber_count
FROM plans p
LEFT JOIN subscribers s
    ON p.plan_id = s.plan_id
GROUP BY p.plan_id, p.plan_name
ORDER BY subscriber_count DESC;
GO

-- REPORT 8: TOP 10 DATA CONSUMERS

SELECT TOP 10
    s.subscriber_id,
    s.subscriber_name,
    SUM(u.data_used_gb) AS total_data_used
FROM subscribers s
INNER JOIN usage_records u
    ON s.subscriber_id = u.subscriber_id
GROUP BY s.subscriber_id, s.subscriber_name
ORDER BY total_data_used DESC;
GO

-- =====================================================
-- TASK 2: STRING AND DATE FUNCTIONS
-- =====================================================

SELECT
    invoice_id,

    CONCAT(
        'INV-',
        RIGHT(
            CONCAT('000000', CAST(invoice_id AS VARCHAR(6))),
            6
        )
    ) AS formatted_invoice_number,

    UPPER(invoice_number) AS invoice_number_upper,

    due_date,

    DATEDIFF(
        DAY,
        due_date,
        CAST(GETDATE() AS DATE)
    ) AS days_from_due_date,

    CASE
        WHEN payment_status = 'Paid'
            THEN 'Paid'

        WHEN due_date < CAST(GETDATE() AS DATE)
            THEN 'Overdue'

        WHEN due_date = CAST(GETDATE() AS DATE)
            THEN 'Due Today'

        ELSE 'Upcoming'
    END AS due_date_status

FROM invoices;
GO

-- =====================================================
-- TASK 3: NULL BEHAVIOUR IN SUM AND AVG
-- =====================================================

SELECT
    s.subscriber_id,
    s.subscriber_name,

    COUNT(u.usage_id) AS usage_record_count,

    SUM(u.data_used_gb) AS total_data_usage,

    AVG(u.data_used_gb) AS average_data_usage

FROM subscribers s
LEFT JOIN usage_records u
    ON s.subscriber_id = u.subscriber_id

GROUP BY s.subscriber_id, s.subscriber_name;
GO

-- Compare NULL and zero treatment

SELECT
    AVG(data_used_gb) AS average_ignoring_null,
    AVG(ISNULL(data_used_gb, 0)) AS average_treating_null_as_zero,
    SUM(data_used_gb) AS total_usage
FROM usage_records;
GO

PRINT 'Telecom reporting completed.';
GO
