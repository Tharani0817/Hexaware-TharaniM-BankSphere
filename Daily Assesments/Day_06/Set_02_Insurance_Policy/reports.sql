
-- =====================================================
-- HEXAWARE DAY 06
-- SET 02: INSURANCE POLICY REPORTING
-- SQL SERVER 2025
-- =====================================================

-- REPORT 1: POLICIES EXPIRING IN NEXT 30 DAYS

SELECT
    policy_id,
    policy_number,
    customer_id,
    expiry_date
FROM policies
WHERE expiry_date >= CAST(GETDATE() AS DATE)
AND expiry_date < DATEADD(
    DAY, 31, CAST(GETDATE() AS DATE)
)
AND status = 'Active';
GO

-- REPORT 2: PREMIUM COLLECTED PER PRODUCT

SELECT
    pr.product_id,
    pr.product_name,
    SUM(pm.premium_amount) AS total_premium
FROM products pr
INNER JOIN policies p
    ON pr.product_id = p.product_id
INNER JOIN premiums pm
    ON p.policy_id = pm.policy_id
GROUP BY pr.product_id, pr.product_name
ORDER BY total_premium DESC;
GO

-- REPORT 3: CUSTOMERS WITH MORE THAN ONE ACTIVE POLICY

SELECT
    c.customer_id,
    c.customer_name,
    COUNT(p.policy_id) AS active_policy_count
FROM customers c
INNER JOIN policies p
    ON c.customer_id = p.customer_id
WHERE p.status = 'Active'
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(p.policy_id) > 1;
GO

-- REPORT 4: CLAIM RATIO PER PRODUCT

WITH ProductTotals AS
(
    SELECT
        pr.product_id,
        pr.product_name,
        SUM(pm.premium_amount) AS total_premium
    FROM products pr
    INNER JOIN policies p
        ON pr.product_id = p.product_id
    INNER JOIN premiums pm
        ON p.policy_id = pm.policy_id
    GROUP BY pr.product_id, pr.product_name
),
ClaimTotals AS
(
    SELECT
        p.product_id,
        SUM(cl.claim_amount) AS total_claims
    FROM policies p
    INNER JOIN claims cl
        ON p.policy_id = cl.policy_id
    GROUP BY p.product_id
)
SELECT
    pt.product_name,
    pt.total_premium,
    ISNULL(ct.total_claims, 0) AS total_claims,
    ROUND(
        ISNULL(ct.total_claims, 0) * 100.0 /
        NULLIF(pt.total_premium, 0),
        2
    ) AS claim_ratio_percentage
FROM ProductTotals pt
LEFT JOIN ClaimTotals ct
    ON pt.product_id = ct.product_id;
GO

-- REPORT 5: POLICIES WITHOUT CLAIMS

SELECT
    p.policy_id,
    p.policy_number,
    p.customer_id
FROM policies p
LEFT JOIN claims cl
    ON p.policy_id = cl.policy_id
WHERE cl.claim_id IS NULL;
GO

-- REPORT 6: AVERAGE PREMIUM BY AGE BAND

WITH CustomerAge AS
(
    SELECT
        customer_id,
        CASE
            WHEN DATEDIFF(
                YEAR, date_of_birth, GETDATE()
            ) < 30 THEN 'Below 30'

            WHEN DATEDIFF(
                YEAR, date_of_birth, GETDATE()
            ) BETWEEN 30 AND 44 THEN '30-44'

            WHEN DATEDIFF(
                YEAR, date_of_birth, GETDATE()
            ) BETWEEN 45 AND 59 THEN '45-59'

            ELSE '60 and above'
        END AS age_band
    FROM customers
)
SELECT
    ca.age_band,
    ROUND(AVG(pm.premium_amount), 2) AS average_premium
FROM CustomerAge ca
INNER JOIN policies p
    ON ca.customer_id = p.customer_id
INNER JOIN premiums pm
    ON p.policy_id = pm.policy_id
GROUP BY ca.age_band;
GO

-- REPORT 7: MONTHLY NEW POLICIES

SELECT
    YEAR(start_date) AS policy_year,
    MONTH(start_date) AS policy_month,
    COUNT(*) AS new_policy_count
FROM policies
GROUP BY YEAR(start_date), MONTH(start_date)
ORDER BY policy_year, policy_month;
GO

-- REPORT 8: TOP 5 AGENTS BY PREMIUM

SELECT TOP 5
    a.agent_id,
    a.agent_name,
    SUM(pm.premium_amount) AS total_premium
FROM agents a
INNER JOIN policies p
    ON a.agent_id = p.agent_id
INNER JOIN premiums pm
    ON p.policy_id = pm.policy_id
GROUP BY a.agent_id, a.agent_name
ORDER BY total_premium DESC;
GO

-- =====================================================
-- TASK 2: DATE, CASE AND STRING FUNCTIONS
-- =====================================================

SELECT
    policy_id,
    UPPER(policy_number) AS formatted_policy_number,

    DATEDIFF(
        DAY,
        start_date,
        GETDATE()
    ) AS policy_age_days,

    CASE
        WHEN DATEDIFF(
            DAY, start_date, GETDATE()
        ) < 365 THEN 'New Policy'

        WHEN DATEDIFF(
            DAY, start_date, GETDATE()
        ) < 1825 THEN 'Medium-Term Policy'

        ELSE 'Long-Term Policy'
    END AS policy_age_band,

    CONCAT(
        'POL-',
        RIGHT(
            CONCAT('000000', policy_id),
            6
        )
    ) AS display_policy_id,

    CONCAT(
        'XXXXXX',
        RIGHT(policy_number, 4)
    ) AS masked_policy_number

FROM policies;
GO

-- DATEADD DEMONSTRATION

SELECT
    policy_id,
    expiry_date,
    DATEADD(DAY, 30, expiry_date) AS extended_date
FROM policies;
GO

-- =====================================================
-- TASK 3: WHERE VS HAVING
-- =====================================================

-- WHERE filters individual records before grouping.

SELECT
    product_id,
    SUM(premium_amount) AS total_premium
FROM
(
    SELECT
        p.product_id,
        pm.premium_amount
    FROM policies p
    INNER JOIN premiums pm
        ON p.policy_id = pm.policy_id
    WHERE p.status = 'Active'
) AS ActivePremiums
GROUP BY product_id;
GO

-- HAVING filters aggregated groups.

SELECT
    product_id,
    SUM(premium_amount) AS total_premium
FROM
(
    SELECT
        p.product_id,
        pm.premium_amount
    FROM policies p
    INNER JOIN premiums pm
        ON p.policy_id = pm.policy_id
    WHERE p.status = 'Active'
) AS ActivePremiums
GROUP BY product_id
HAVING SUM(premium_amount) > 10000;
GO

PRINT 'Insurance reporting completed.';
GO
