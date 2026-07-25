/*
===============================================================================
Data Segmentation Analysis
===============================================================================
Script Purpose:
    This script segments products and customers into meaningful
    business categories to support targeted analysis and
    decision-making.

    It performs the following tasks:

    1. Groups products into cost ranges.
    2. Counts the number of products within each cost segment.
    3. Segments customers based on their purchase history and
       total spending.
    4. Counts the number of customers in each customer segment.

SQL Functions Used:
    - CASE
    - SUM()
    - COUNT()
    - MIN()
    - MAX()
    - DATEDIFF()
    - GROUP BY
    - ORDER BY
    - Common Table Expression (CTE)
===============================================================================
*/

--=============================================================================
-- Product Segmentation by Cost Range
--=============================================================================

WITH product_segments AS
(
    SELECT
        product_key,
        product_name,
        cost,
        CASE
            WHEN cost < 100 THEN 'Below 100'
            WHEN cost BETWEEN 100 AND 500 THEN '100 - 500'
            WHEN cost BETWEEN 500 AND 1000 THEN '500 - 1000'
            ELSE 'Above 1000'
        END AS cost_range
    FROM gold.dim_products
)

SELECT
    cost_range,
    COUNT(product_key) AS total_products
FROM product_segments
GROUP BY
    cost_range
ORDER BY
    total_products DESC;
GO

--=============================================================================
-- Customer Segmentation by Spending Behaviour
--=============================================================================

WITH customer_spending AS
(
    SELECT
        c.customer_key,
        SUM(f.sales_amount) AS total_spending,
        MIN(f.order_date) AS first_order_date,
        MAX(f.order_date) AS last_order_date,
        DATEDIFF(
            MONTH,
            MIN(f.order_date),
            MAX(f.order_date)
        ) AS customer_lifespan
    FROM gold.fact_sales AS f
    LEFT JOIN gold.dim_customers AS c
        ON f.customer_key = c.customer_key
    GROUP BY
        c.customer_key
)

SELECT
    customer_segment,
    COUNT(customer_key) AS total_customers
FROM
(
    SELECT
        customer_key,
        CASE
            WHEN customer_lifespan >= 12
                 AND total_spending > 5000
                THEN 'VIP'

            WHEN customer_lifespan >= 12
                 AND total_spending <= 5000
                THEN 'Regular'

            ELSE 'New'
        END AS customer_segment
    FROM customer_spending
) AS segmented_customers
GROUP BY
    customer_segment
ORDER BY
    total_customers DESC;
GO