/*
===============================================================================
Explore Dimension Tables
===============================================================================
Script Purpose:
    This script is used to explore the data stored in the
    dimension tables of the Gold layer.

    It performs the following tasks:

    1. Displays the list of unique customer countries.
    2. Displays the product hierarchy including categories,
       subcategories, and product names.

SQL Functions Used:
    - DISTINCT
    - ORDER BY
===============================================================================
*/

--=============================================================================
-- View Unique Customer Countries
--=============================================================================

SELECT DISTINCT
    country
FROM gold.dim_customers
ORDER BY country;
GO

--=============================================================================
-- View Product Hierarchy
--=============================================================================

SELECT DISTINCT
    category,
    subcategory,
    product_name
FROM gold.dim_products
ORDER BY
    category,
    subcategory,
    product_name;
GO