
-- =====================================================
-- HEXAWARE DAY 07
-- SET 01: LOGISTICS SHIPMENT ANALYSIS
-- SQL SERVER 2025
-- =====================================================

-- Q1. DELAYED SHIPMENTS BY MORE THAN TWO DAYS
-- INNER JOIN

SELECT
    s.shipment_id,
    c.carrier_name,
    cu.customer_name,
    s.expected_date,
    s.delivered_date,
    DATEDIFF(DAY, s.expected_date, s.delivered_date)
        AS delay_days
FROM shipments s
INNER JOIN carriers c
    ON s.carrier_id = c.carrier_id
INNER JOIN customers cu
    ON s.customer_id = cu.customer_id
WHERE s.delivered_date > DATEADD(DAY, 2, s.expected_date);
GO

-- Q2. HUBS WITH NO OUTBOUND SHIPMENTS
-- LEFT JOIN

SELECT
    h.hub_id,
    h.hub_name
FROM hubs h
LEFT JOIN shipments s
    ON h.hub_id = s.origin_hub_id
WHERE s.shipment_id IS NULL;
GO

-- Q3. EMPLOYEES WITH THEIR SUPERVISORS
-- SELF JOIN

SELECT
    e.employee_id,
    e.employee_name,
    m.employee_name AS supervisor_name
FROM employees e
LEFT JOIN employees m
    ON e.supervisor_id = m.employee_id;
GO

-- Q4. ALL HUBS AND SHIPMENT ORIGIN INFORMATION
-- FULL OUTER JOIN

SELECT
    h.hub_name,
    s.shipment_id,
    s.origin_hub_id
FROM hubs h
FULL OUTER JOIN shipments s
    ON h.hub_id = s.origin_hub_id;
GO

-- Q5. CUSTOMERS WHO SHIPPED TO EVERY HUB
-- NOT EXISTS (RELATIONAL DIVISION)

SELECT
    c.customer_id,
    c.customer_name
FROM customers c
WHERE NOT EXISTS
(
    SELECT 1
    FROM hubs h
    WHERE NOT EXISTS
    (
        SELECT 1
        FROM shipments s
        WHERE s.customer_id = c.customer_id
        AND s.destination_hub_id = h.hub_id
    )
);
GO

-- Q6. CARRIERS WHOSE AVERAGE DELAY
-- IS ABOVE THE OVERALL AVERAGE
-- ANY SUBQUERY

SELECT
    c.carrier_id,
    c.carrier_name,
    AVG(
        CAST(
            DATEDIFF(
                DAY,
                s.expected_date,
                s.delivered_date
            ) AS DECIMAL(10,2)
        )
    ) AS average_delay
FROM carriers c
INNER JOIN shipments s
    ON c.carrier_id = s.carrier_id
WHERE s.delivered_date IS NOT NULL
AND s.delivered_date > s.expected_date
GROUP BY c.carrier_id, c.carrier_name
HAVING AVG(
    CAST(
        DATEDIFF(
            DAY,
            s.expected_date,
            s.delivered_date
        ) AS DECIMAL(10,2)
    )
) > ANY
(
    SELECT AVG(
        CAST(
            DATEDIFF(
                DAY,
                expected_date,
                delivered_date
            ) AS DECIMAL(10,2)
        )
    )
    FROM shipments
    WHERE delivered_date IS NOT NULL
    AND delivered_date > expected_date
);
GO

-- Q7. SHIPMENTS COSTLIER THAN ALL SHIPMENTS
-- FROM A PARTICULAR HUB (HUB 1)
-- ALL SUBQUERY

SELECT
    shipment_id,
    shipping_cost
FROM shipments
WHERE shipping_cost > ALL
(
    SELECT shipping_cost
    FROM shipments
    WHERE origin_hub_id = 1
);
GO

-- Q8. CUSTOMERS WITH AT LEAST ONE DELIVERED SHIPMENT
-- EXISTS

SELECT
    c.customer_id,
    c.customer_name
FROM customers c
WHERE EXISTS
(
    SELECT 1
    FROM shipments s
    WHERE s.customer_id = c.customer_id
    AND s.delivered_date IS NOT NULL
);
GO

-- Q9. REWRITE SUBQUERY AS JOIN
-- CUSTOMERS WITH DELIVERED SHIPMENTS

SELECT DISTINCT
    c.customer_id,
    c.customer_name
FROM customers c
INNER JOIN shipments s
    ON c.customer_id = s.customer_id
WHERE s.delivered_date IS NOT NULL;
GO

-- Q10. CARRIERS WITH DELAYS ABOVE THE OVERALL AVERAGE
-- JOIN VERSION OF THE AVERAGE-DELAY SUBQUERY

WITH OverallDelay AS
(
    SELECT AVG(
        CAST(
            DATEDIFF(
                DAY,
                expected_date,
                delivered_date
            ) AS DECIMAL(10,2)
        )
    ) AS avg_delay
    FROM shipments
    WHERE delivered_date IS NOT NULL
    AND delivered_date > expected_date
),
CarrierDelay AS
(
    SELECT
        carrier_id,
        AVG(
            CAST(
                DATEDIFF(
                    DAY,
                    expected_date,
                    delivered_date
                ) AS DECIMAL(10,2)
            )
        ) AS avg_delay
    FROM shipments
    WHERE delivered_date IS NOT NULL
    AND delivered_date > expected_date
    GROUP BY carrier_id
)
SELECT
    c.carrier_name,
    cd.avg_delay
FROM CarrierDelay cd
INNER JOIN carriers c
    ON cd.carrier_id = c.carrier_id
CROSS JOIN OverallDelay od
WHERE cd.avg_delay > od.avg_delay;
GO

-- =====================================================
-- TASK 3: SUBQUERY REWRITE AS JOIN
-- =====================================================

-- ORIGINAL SUBQUERY

SELECT customer_id, customer_name
FROM customers
WHERE customer_id IN
(
    SELECT customer_id
    FROM shipments
);
GO

-- EQUIVALENT JOIN

SELECT DISTINCT
    c.customer_id,
    c.customer_name
FROM customers c
INNER JOIN shipments s
    ON c.customer_id = s.customer_id;
GO

-- =====================================================
-- TASK 4: SECOND-HIGHEST SHIPPING COST PER HUB
-- =====================================================

SELECT
    h.hub_id,
    h.hub_name,
    (
        SELECT MAX(s1.shipping_cost)
        FROM shipments s1
        WHERE s1.origin_hub_id = h.hub_id
        AND s1.shipping_cost <
        (
            SELECT MAX(s2.shipping_cost)
            FROM shipments s2
            WHERE s2.origin_hub_id = h.hub_id
        )
    ) AS second_highest_shipping_cost
FROM hubs h;
GO

PRINT 'Logistics reporting completed.';
GO
