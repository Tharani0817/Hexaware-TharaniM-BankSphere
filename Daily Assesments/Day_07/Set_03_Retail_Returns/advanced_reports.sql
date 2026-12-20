
-- =====================================================
-- HEXAWARE DAY 07
-- SET 03: RETAIL RETURNS AND REFUNDS
-- SQL SERVER 2025
-- =====================================================

-- Q1. PRODUCTS WITH RETURN RATE ABOVE 10%

SELECT
    p.product_id,
    p.product_name,
    SUM(r.quantity) AS returned_quantity,
    SUM(s.quantity_sold) AS sold_quantity,
    ROUND(
        SUM(r.quantity) * 100.0 /
        NULLIF(SUM(s.quantity_sold), 0),
        2
    ) AS return_rate
FROM products p
INNER JOIN sales s
    ON p.product_id = s.product_id
LEFT JOIN returns r
    ON p.product_id = r.product_id
GROUP BY p.product_id, p.product_name
HAVING SUM(r.quantity) * 100.0 /
       NULLIF(SUM(s.quantity_sold), 0) > 10;
GO

-- Q2. CUSTOMERS WITH RETURNS BUT NO REFUND

SELECT DISTINCT
    c.customer_id,
    c.customer_name
FROM customers c
INNER JOIN returns r
    ON c.customer_id = r.customer_id
WHERE NOT EXISTS
(
    SELECT 1
    FROM refunds f
    WHERE f.return_id = r.return_id
);
GO

-- Q3. STORES WITH HIGHEST REFUND VALUE

SELECT TOP 5
    st.store_id,
    st.store_name,
    SUM(f.refund_amount) AS total_refunds
FROM stores st
INNER JOIN returns r
    ON st.store_id = r.store_id
INNER JOIN refunds f
    ON r.return_id = f.return_id
GROUP BY st.store_id, st.store_name
ORDER BY total_refunds DESC;
GO

-- Q4. EMPLOYEES AND THEIR MANAGERS
-- SELF JOIN

SELECT
    e.employee_id,
    e.employee_name,
    m.employee_name AS manager_name
FROM employees e
LEFT JOIN employees m
    ON e.manager_id = m.employee_id;
GO

-- Q5. PRODUCTS THAT HAVE BEEN RETURNED
-- IN SUBQUERY USING IN

SELECT
    product_id,
    product_name
FROM products
WHERE product_id IN
(
    SELECT product_id
    FROM returns
);
GO

-- Q6. PRODUCTS THAT HAVE NEVER BEEN RETURNED
-- DEMONSTRATION OF NOT IN NULL PITFALL

SELECT
    product_id,
    product_name
FROM products
WHERE product_id NOT IN
(
    SELECT product_id
    FROM returns
    WHERE product_id IS NOT NULL
);
GO

-- NULL PITFALL DEMONSTRATION

SELECT
    product_id,
    product_name
FROM products
WHERE product_id NOT IN
(
    SELECT product_id
    FROM returns
);
GO

-- CORRECT SOLUTION USING NOT EXISTS

SELECT
    p.product_id,
    p.product_name
FROM products p
WHERE NOT EXISTS
(
    SELECT 1
    FROM returns r
    WHERE r.product_id = p.product_id
);
GO

-- Q7. STORES WITH REFUND VALUE GREATER THAN
-- ANY OTHER STORE IN THE SAME REGION

WITH StoreRefunds AS
(
    SELECT
        st.store_id,
        st.store_name,
        st.region,
        ISNULL(SUM(f.refund_amount), 0) AS total_refunds
    FROM stores st
    LEFT JOIN returns r
        ON st.store_id = r.store_id
    LEFT JOIN refunds f
        ON r.return_id = f.return_id
    GROUP BY
        st.store_id,
        st.store_name,
        st.region
)
SELECT *
FROM StoreRefunds sr
WHERE total_refunds > ANY
(
    SELECT sr2.total_refunds
    FROM StoreRefunds sr2
    WHERE sr2.region = sr.region
    AND sr2.store_id <> sr.store_id
);
GO

-- Q8. STORES WITH REFUND VALUE GREATER THAN
-- ALL OTHER STORES IN THE SAME REGION

WITH StoreRefunds AS
(
    SELECT
        st.store_id,
        st.store_name,
        st.region,
        ISNULL(SUM(f.refund_amount), 0) AS total_refunds
    FROM stores st
    LEFT JOIN returns r
        ON st.store_id = r.store_id
    LEFT JOIN refunds f
        ON r.return_id = f.return_id
    GROUP BY
        st.store_id,
        st.store_name,
        st.region
)
SELECT *
FROM StoreRefunds sr
WHERE total_refunds > ALL
(
    SELECT sr2.total_refunds
    FROM StoreRefunds sr2
    WHERE sr2.region = sr.region
    AND sr2.store_id <> sr.store_id
);
GO

-- Q9. CUSTOMERS WITH RETURNS USING EXISTS

SELECT
    c.customer_id,
    c.customer_name
FROM customers c
WHERE EXISTS
(
    SELECT 1
    FROM returns r
    WHERE r.customer_id = c.customer_id
);
GO

-- Q10. CUSTOMERS WITH NO RETURNS

SELECT
    c.customer_id,
    c.customer_name
FROM customers c
WHERE NOT EXISTS
(
    SELECT 1
    FROM returns r
    WHERE r.customer_id = c.customer_id
);
GO

-- =====================================================
-- TASK 4: TWO NESTED SUBQUERIES
-- =====================================================

-- NESTED QUERY 1:
-- PRODUCTS WITH RETURN QUANTITY ABOVE
-- THE AVERAGE PRODUCT RETURN QUANTITY

SELECT
    p.product_id,
    p.product_name
FROM products p
WHERE
(
    SELECT ISNULL(SUM(r.quantity), 0)
    FROM returns r
    WHERE r.product_id = p.product_id
) >
(
    SELECT AVG(product_return_quantity)
    FROM
    (
        SELECT
            SUM(quantity) AS product_return_quantity
        FROM returns
        GROUP BY product_id
    ) AS ProductReturnTotals
);
GO

-- NESTED QUERY 2:
-- STORES WITH REFUNDS ABOVE THE AVERAGE
-- REFUND TOTAL OF ALL STORES

SELECT
    st.store_id,
    st.store_name
FROM stores st
WHERE
(
    SELECT ISNULL(SUM(f.refund_amount), 0)
    FROM returns r
    INNER JOIN refunds f
        ON r.return_id = f.return_id
    WHERE r.store_id = st.store_id
) >
(
    SELECT AVG(store_refund_total)
    FROM
    (
        SELECT
            st2.store_id,
            ISNULL(SUM(f2.refund_amount), 0)
                AS store_refund_total
        FROM stores st2
        LEFT JOIN returns r2
            ON st2.store_id = r2.store_id
        LEFT JOIN refunds f2
            ON r2.return_id = f2.return_id
        GROUP BY st2.store_id
    ) AS StoreTotals
);
GO

PRINT 'Retail returns reporting completed.';
GO
