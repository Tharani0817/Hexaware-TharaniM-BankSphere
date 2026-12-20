
-- =====================================================
-- HEXAWARE DAY 06
-- SET 01: RETAIL SALES REPORTING
-- SQL SERVER 2025
-- =====================================================

-- REPORT 1: TOP 5 PRODUCTS BY REVENUE

SELECT TOP 5
    p.product_id,
    p.product_name,
    SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM products p
INNER JOIN order_items oi
    ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_revenue DESC;
GO

-- REPORT 2: MONTH-WISE SALES

SELECT
    YEAR(o.order_date) AS sales_year,
    MONTH(o.order_date) AS sales_month,
    SUM(oi.quantity * oi.unit_price) AS monthly_sales
FROM orders o
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY YEAR(o.order_date), MONTH(o.order_date)
ORDER BY sales_year, sales_month;
GO

-- REPORT 3: CUSTOMERS WITH MORE THAN THREE ORDERS

SELECT
    c.customer_id,
    c.customer_name,
    COUNT(o.order_id) AS total_orders
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(o.order_id) > 3;
GO

-- REPORT 4: AVERAGE BASKET VALUE PER CITY

WITH OrderTotals AS
(
    SELECT
        o.order_id,
        o.customer_id,
        SUM(oi.quantity * oi.unit_price) AS basket_value
    FROM orders o
    INNER JOIN order_items oi
        ON o.order_id = oi.order_id
    GROUP BY o.order_id, o.customer_id
)
SELECT
    c.city,
    ROUND(AVG(ot.basket_value), 2) AS average_basket_value
FROM OrderTotals ot
INNER JOIN customers c
    ON ot.customer_id = c.customer_id
GROUP BY c.city
ORDER BY average_basket_value DESC;
GO

-- REPORT 5: ORDERS WITHOUT PAYMENT
-- LEFT JOIN

SELECT
    o.order_id,
    o.customer_id,
    o.order_date,
    o.payment_status
FROM orders o
LEFT JOIN
(
    SELECT order_id
    FROM orders
    WHERE payment_status = 'Paid'
) paid
    ON o.order_id = paid.order_id
WHERE paid.order_id IS NULL;
GO

-- REPORT 6: CUSTOMERS WITH NO ORDERS

SELECT
    c.customer_id,
    c.customer_name,
    c.city
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;
GO

-- REPORT 7: PRODUCT CATEGORY REVENUE SHARE

WITH CategoryRevenue AS
(
    SELECT
        cat.category_id,
        cat.category_name,
        SUM(oi.quantity * oi.unit_price) AS revenue
    FROM categories cat
    INNER JOIN products p
        ON cat.category_id = p.category_id
    INNER JOIN order_items oi
        ON p.product_id = oi.product_id
    GROUP BY cat.category_id, cat.category_name
)
SELECT
    category_name,
    revenue,
    ROUND(
        revenue * 100.0 /
        NULLIF(SUM(revenue) OVER (), 0),
        2
    ) AS revenue_percentage
FROM CategoryRevenue
ORDER BY revenue DESC;
GO

-- REPORT 8: DAY WITH HIGHEST SALES

SELECT TOP 1
    CAST(o.order_date AS DATE) AS sales_date,
    SUM(oi.quantity * oi.unit_price) AS daily_sales
FROM orders o
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY CAST(o.order_date AS DATE)
ORDER BY daily_sales DESC;
GO

-- =====================================================
-- TASK 2: STRING, DATE AND MATHEMATICAL FUNCTIONS
-- =====================================================

SELECT
    UPPER(c.customer_name) AS customer_name_upper,
    CONCAT(c.customer_name, ' - ', c.city) AS customer_details,
    DATEDIFF(DAY, o.order_date, GETDATE()) AS days_since_order,
    FORMAT(o.order_date, 'dd-MMM-yyyy') AS formatted_order_date,
    ROUND(
        SUM(oi.quantity * oi.unit_price),
        2
    ) AS order_total
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY
    c.customer_name,
    c.city,
    o.order_id,
    o.order_date;
GO

-- =====================================================
-- TASK 3: NULL BEHAVIOUR
-- =====================================================

SELECT
    COUNT(*) AS total_order_items,
    COUNT(unit_price) AS non_null_prices,
    AVG(unit_price) AS average_unit_price
FROM order_items;
GO

-- Compare AVG with and without NULL values

SELECT
    AVG(unit_price) AS average_ignoring_null,
    AVG(ISNULL(unit_price, 0)) AS average_treating_null_as_zero
FROM order_items;
GO

PRINT 'Retail Sales Reporting completed.';
GO
