/*
===============================================================================
Part-to-Whole Analysis
===============================================================================
Script Purpose:
    This script measures the contribution of each product
    category to the overall business sales.

    It performs the following tasks:

    1. Calculates total sales for each product category.
    2. Calculates the overall business sales.
    3. Determines each category's percentage contribution
       to total sales.
    4. Ranks categories based on their sales contribution.

SQL Functions Used:
    - SUM()
    - SUM() OVER()
    - CAST()
    - ROUND()
    - GROUP BY
    - ORDER BY
    - Common Table Expression (CTE)
===============================================================================
*/

--=============================================================================
-- Sales Contribution by Product Category
--=============================================================================

WITH category_sales AS
(
    SELECT
        p.category,
        SUM(f.sales_amount) AS total_sales
    FROM gold.fact_sales AS f
    LEFT JOIN gold.dim_products AS p
        ON f.product_key = p.product_key
    GROUP BY
        p.category
)

SELECT
    category,
    total_sales,
    SUM(total_sales) OVER () AS overall_sales,

    ROUND(
        (
            CAST(total_sales AS FLOAT)
            / SUM(total_sales) OVER ()
        ) * 100,
        2
    ) AS percentage_of_total_sales

FROM category_sales
ORDER BY
    total_sales DESC;
GO