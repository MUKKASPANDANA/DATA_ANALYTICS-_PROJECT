/*
===============================================================================
Change Over Time Analysis
===============================================================================
Script Purpose:
    This script analyzes business performance over time to
    identify trends, growth patterns, and seasonal changes.

    It performs the following tasks:

    1. Analyzes monthly sales performance.
    2. Calculates total sales for each month.
    3. Counts the number of active customers.
    4. Calculates the total quantity of products sold.
    5. Demonstrates different SQL techniques for time-based analysis.

SQL Functions Used:
    - YEAR()
    - MONTH()
    - DATETRUNC()
    - FORMAT()
    - SUM()
    - COUNT()
    - GROUP BY
    - ORDER BY
===============================================================================
*/

--=============================================================================
-- Monthly Sales Analysis Using YEAR() and MONTH()
--=============================================================================

SELECT
    YEAR(order_date) AS order_year,
    MONTH(order_date) AS order_month,
    SUM(sales_amount) AS total_sales,
    COUNT(DISTINCT customer_key) AS active_customers,
    SUM(quantity) AS total_quantity
FROM gold.fact_sales
WHERE order_date IS NOT NULL
GROUP BY
    YEAR(order_date),
    MONTH(order_date)
ORDER BY
    order_year,
    order_month;
GO

--=============================================================================
-- Monthly Sales Analysis Using DATETRUNC()
--=============================================================================

SELECT
    DATETRUNC(MONTH, order_date) AS order_month,
    SUM(sales_amount) AS total_sales,
    COUNT(DISTINCT customer_key) AS active_customers,
    SUM(quantity) AS total_quantity
FROM gold.fact_sales
WHERE order_date IS NOT NULL
GROUP BY
    DATETRUNC(MONTH, order_date)
ORDER BY
    order_month;
GO

--=============================================================================
-- Monthly Sales Analysis Using FORMAT()
--=============================================================================

SELECT
    FORMAT(order_date, 'yyyy-MMM') AS order_month,
    SUM(sales_amount) AS total_sales,
    COUNT(DISTINCT customer_key) AS active_customers,
    SUM(quantity) AS total_quantity
FROM gold.fact_sales
WHERE order_date IS NOT NULL
GROUP BY
    FORMAT(order_date, 'yyyy-MMM')
ORDER BY
    order_month;
GO