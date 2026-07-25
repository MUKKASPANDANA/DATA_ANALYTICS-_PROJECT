/*
===============================================================================
Ranking Analysis
===============================================================================
Script Purpose:
    This script ranks business entities based on their
    performance to identify top and bottom performers.

    It performs the following tasks:

    1. Identifies the top 5 revenue-generating products.
    2. Demonstrates flexible ranking using window functions.
    3. Identifies the bottom 5 products by revenue.
    4. Identifies the top 10 highest revenue-generating customers.
    5. Identifies the 3 customers with the fewest orders.

SQL Functions Used:
    - TOP
    - SUM()
    - COUNT()
    - RANK()
    - GROUP BY
    - ORDER BY
    - LEFT JOIN
===============================================================================
*/

--=============================================================================
-- Top 5 Products by Revenue
--=============================================================================

SELECT TOP (5)
    p.product_name,
    SUM(f.sales_amount) AS total_revenue
FROM gold.fact_sales AS f
LEFT JOIN gold.dim_products AS p
    ON f.product_key = p.product_key
GROUP BY
    p.product_name
ORDER BY
    total_revenue DESC;
GO

--=============================================================================
-- Top 5 Products by Revenue Using Window Function
--=============================================================================

SELECT
    product_name,
    total_revenue,
    product_rank
FROM
(
    SELECT
        p.product_name,
        SUM(f.sales_amount) AS total_revenue,
        RANK() OVER (ORDER BY SUM(f.sales_amount) DESC) AS product_rank
    FROM gold.fact_sales AS f
    LEFT JOIN gold.dim_products AS p
        ON f.product_key = p.product_key
    GROUP BY
        p.product_name
) AS ranked_products
WHERE product_rank <= 5;
GO

--=============================================================================
-- Bottom 5 Products by Revenue
--=============================================================================

SELECT TOP (5)
    p.product_name,
    SUM(f.sales_amount) AS total_revenue
FROM gold.fact_sales AS f
LEFT JOIN gold.dim_products AS p
    ON f.product_key = p.product_key
GROUP BY
    p.product_name
ORDER BY
    total_revenue ASC;
GO

--=============================================================================
-- Top 10 Customers by Revenue
--=============================================================================

SELECT TOP (10)
    c.customer_key,
    c.first_name,
    c.last_name,
    SUM(f.sales_amount) AS total_revenue
FROM gold.fact_sales AS f
LEFT JOIN gold.dim_customers AS c
    ON f.customer_key = c.customer_key
GROUP BY
    c.customer_key,
    c.first_name,
    c.last_name
ORDER BY
    total_revenue DESC;
GO

--=============================================================================
-- Bottom 3 Customers by Number of Orders
--=============================================================================

SELECT TOP (3)
    c.customer_key,
    c.first_name,
    c.last_name,
    COUNT(DISTINCT f.order_number) AS total_orders
FROM gold.fact_sales AS f
LEFT JOIN gold.dim_customers AS c
    ON f.customer_key = c.customer_key
GROUP BY
    c.customer_key,
    c.first_name,
    c.last_name
ORDER BY
    total_orders ASC;
GO