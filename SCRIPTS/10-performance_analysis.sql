/*
===============================================================================
Performance Analysis
===============================================================================
Script Purpose:
    This script evaluates product performance over multiple years
    by comparing yearly sales against historical trends.

    It performs the following tasks:

    1. Calculates yearly sales for each product.
    2. Calculates the average yearly sales for each product.
    3. Compares current sales with the product's average sales.
    4. Performs Year-over-Year (YoY) analysis using previous year's sales.
    5. Classifies sales performance based on average and YoY changes.

SQL Functions Used:
    - LAG()
    - AVG() OVER()
    - CASE
    - YEAR()
    - SUM()
    - PARTITION BY
    - ORDER BY
    - Common Table Expression (CTE)
===============================================================================
*/

--=============================================================================
-- Year-over-Year Product Performance Analysis
--=============================================================================

WITH yearly_product_sales AS
(
    SELECT
        YEAR(f.order_date) AS order_year,
        p.product_name,
        SUM(f.sales_amount) AS current_sales
    FROM gold.fact_sales AS f
    LEFT JOIN gold.dim_products AS p
        ON f.product_key = p.product_key
    WHERE f.order_date IS NOT NULL
    GROUP BY
        YEAR(f.order_date),
        p.product_name
)

SELECT
    order_year,
    product_name,
    current_sales,

    AVG(current_sales) OVER (
        PARTITION BY product_name
    ) AS average_sales,

    current_sales -
    AVG(current_sales) OVER (
        PARTITION BY product_name
    ) AS difference_from_average,

    CASE
        WHEN current_sales >
             AVG(current_sales) OVER (PARTITION BY product_name)
            THEN 'Above Average'
        WHEN current_sales <
             AVG(current_sales) OVER (PARTITION BY product_name)
            THEN 'Below Average'
        ELSE 'Average'
    END AS average_performance,

    LAG(current_sales) OVER (
        PARTITION BY product_name
        ORDER BY order_year
    ) AS previous_year_sales,

    current_sales -
    LAG(current_sales) OVER (
        PARTITION BY product_name
        ORDER BY order_year
    ) AS year_over_year_difference,

    CASE
        WHEN current_sales >
             LAG(current_sales) OVER (PARTITION BY product_name ORDER BY order_year)
            THEN 'Increase'
        WHEN current_sales <
             LAG(current_sales) OVER (PARTITION BY product_name ORDER BY order_year)
            THEN 'Decrease'
        ELSE 'No Change'
    END AS year_over_year_trend

FROM yearly_product_sales
ORDER BY
    product_name,
    order_year;
GO