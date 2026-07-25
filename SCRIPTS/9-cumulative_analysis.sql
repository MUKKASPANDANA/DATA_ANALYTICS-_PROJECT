/*
===============================================================================
Cumulative Analysis
===============================================================================
Script Purpose:
    This script performs cumulative analysis to measure
    business performance over time.

    It performs the following tasks:

    1. Calculates total sales for each year.
    2. Calculates the cumulative (running) sales total.
    3. Calculates the moving average of product prices.
    4. Demonstrates the use of SQL window functions for
       trend analysis.

SQL Functions Used:
    - SUM() OVER()
    - AVG() OVER()
    - DATETRUNC()
    - GROUP BY
    - ORDER BY
===============================================================================
*/

--=============================================================================
-- Running Total Sales and Moving Average Price
--=============================================================================

SELECT
    order_year,
    total_sales,
    SUM(total_sales) OVER (
        ORDER BY order_year
    ) AS running_total_sales,
    AVG(average_price) OVER (
        ORDER BY order_year
    ) AS moving_average_price
FROM
(
    SELECT
        DATETRUNC(YEAR, order_date) AS order_year,
        SUM(sales_amount) AS total_sales,
        AVG(price) AS average_price
    FROM gold.fact_sales
    WHERE order_date IS NOT NULL
    GROUP BY
        DATETRUNC(YEAR, order_date)
) AS yearly_sales;
GO