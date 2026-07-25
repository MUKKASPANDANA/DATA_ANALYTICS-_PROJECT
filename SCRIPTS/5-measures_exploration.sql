/*
===============================================================================
Explore Business Measures
===============================================================================
Script Purpose:
    This script calculates key business metrics from the
    Gold layer to provide a high-level overview of business
    performance.

    It performs the following tasks:

    1. Calculates total sales revenue.
    2. Calculates the total quantity of products sold.
    3. Calculates the average selling price.
    4. Counts the total number of orders.
    5. Counts the total number of products.
    6. Counts the total number of customers.
    7. Counts the number of customers who placed orders.
    8. Generates a consolidated business metrics report.

SQL Functions Used:
    - COUNT()
    - COUNT(DISTINCT)
    - SUM()
    - AVG()
    - UNION ALL
===============================================================================
*/

--=============================================================================
-- View Total Sales
--=============================================================================

SELECT
    SUM(sales_amount) AS total_sales
FROM gold.fact_sales;
GO

--=============================================================================
-- View Total Quantity Sold
--=============================================================================

SELECT
    SUM(quantity) AS total_quantity
FROM gold.fact_sales;
GO

--=============================================================================
-- View Average Selling Price
--=============================================================================

SELECT
    AVG(price) AS average_price
FROM gold.fact_sales;
GO

--=============================================================================
-- View Total Number of Orders
--=============================================================================

SELECT
    COUNT(DISTINCT order_number) AS total_orders
FROM gold.fact_sales;
GO

--=============================================================================
-- View Total Number of Products
--=============================================================================

SELECT
    COUNT(product_key) AS total_products
FROM gold.dim_products;
GO

--=============================================================================
-- View Total Number of Customers
--=============================================================================

SELECT
    COUNT(customer_key) AS total_customers
FROM gold.dim_customers;
GO

--=============================================================================
-- View Customers Who Placed Orders
--=============================================================================

SELECT
    COUNT(DISTINCT customer_key) AS active_customers
FROM gold.fact_sales;
GO

--=============================================================================
-- Business Metrics Dashboard
--=============================================================================

SELECT
    'Total Sales' AS measure_name,
    SUM(sales_amount) AS measure_value
FROM gold.fact_sales

UNION ALL

SELECT
    'Total Quantity',
    SUM(quantity)
FROM gold.fact_sales

UNION ALL

SELECT
    'Average Price',
    AVG(price)
FROM gold.fact_sales

UNION ALL

SELECT
    'Total Orders',
    COUNT(DISTINCT order_number)
FROM gold.fact_sales

UNION ALL

SELECT
    'Total Products',
    COUNT(product_key)
FROM gold.dim_products

UNION ALL

SELECT
    'Total Customers',
    COUNT(customer_key)
FROM gold.dim_customers

UNION ALL

SELECT
    'Active Customers',
    COUNT(DISTINCT customer_key)
FROM gold.fact_sales;
GO