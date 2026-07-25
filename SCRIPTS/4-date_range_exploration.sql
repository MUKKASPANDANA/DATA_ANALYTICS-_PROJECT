/*
===============================================================================
Explore Date Ranges
===============================================================================
Script Purpose:
    This script explores the time range of data available in the
    Gold layer.

    It performs the following tasks:

    1. Finds the first and last sales order dates.
    2. Calculates the total sales period in months.
    3. Finds the oldest and youngest customers based on birthdate.
    4. Calculates their approximate ages.

SQL Functions Used:
    - MIN()
    - MAX()
    - DATEDIFF()
    - GETDATE()
===============================================================================
*/

--=============================================================================
-- View Sales Date Range
--=============================================================================

SELECT
    MIN(order_date) AS first_order_date,
    MAX(order_date) AS last_order_date,
    DATEDIFF(MONTH, MIN(order_date), MAX(order_date)) AS order_range_months
FROM gold.fact_sales;
GO

--=============================================================================
-- View Customer Age Range
--=============================================================================

SELECT
    MIN(birthdate) AS oldest_birthdate,
    DATEDIFF(YEAR, MIN(birthdate), GETDATE()) AS oldest_age,
    MAX(birthdate) AS youngest_birthdate,
    DATEDIFF(YEAR, MAX(birthdate), GETDATE()) AS youngest_age
FROM gold.dim_customers;
GO