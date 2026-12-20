
-- =====================================================
-- HEXAWARE DAY 08
-- SET 03: RETAIL PRODUCT RANKING
-- =====================================================

-- TASK 3: TOP THREE PRODUCTS PER CATEGORY

WITH ProductSales AS
(
    SELECT
        p.product_id,
        p.product_name,
        p.category_id,
        ISNULL(SUM(s.quantity), 0) AS total_quantity_sold
    FROM dbo.Products p
    LEFT JOIN dbo.Sales s
        ON p.product_id = s.product_id
    GROUP BY
        p.product_id,
        p.product_name,
        p.category_id
),
RankedProducts AS
(
    SELECT
        product_id,
        product_name,
        category_id,
        total_quantity_sold,

        ROW_NUMBER() OVER
        (
            PARTITION BY category_id
            ORDER BY total_quantity_sold DESC, product_id
        ) AS product_rank

    FROM ProductSales
)
SELECT
    product_id,
    product_name,
    category_id,
    total_quantity_sold,
    product_rank
FROM RankedProducts
WHERE product_rank <= 3
ORDER BY category_id, product_rank;
GO

-- =====================================================
-- TASK 4: MONTH-ON-MONTH SALES CHANGE
-- USING LAG AND LEAD
-- =====================================================

WITH MonthlySales AS
(
    SELECT
        product_id,
        YEAR(sale_date) AS sales_year,
        MONTH(sale_date) AS sales_month,
        SUM(total_amount) AS monthly_sales
    FROM dbo.Sales
    GROUP BY
        product_id,
        YEAR(sale_date),
        MONTH(sale_date)
),
SalesComparison AS
(
    SELECT
        product_id,
        sales_year,
        sales_month,
        monthly_sales,

        LAG(monthly_sales) OVER
        (
            PARTITION BY product_id
            ORDER BY sales_year, sales_month
        ) AS previous_month_sales,

        LEAD(monthly_sales) OVER
        (
            PARTITION BY product_id
            ORDER BY sales_year, sales_month
        ) AS next_month_sales

    FROM MonthlySales
)
SELECT
    product_id,
    sales_year,
    sales_month,
    monthly_sales,
    previous_month_sales,

    monthly_sales - previous_month_sales
        AS change_from_previous_month,

    next_month_sales

FROM SalesComparison
ORDER BY product_id, sales_year, sales_month;
GO
