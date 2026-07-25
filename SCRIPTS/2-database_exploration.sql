/*
===============================================================================
Explore Database Structure
===============================================================================
Script Purpose:
    This script helps understand the overall structure of the
    DataWarehouseAnalytics database.

    It performs the following tasks:

    1. Displays all tables available in the database.
    2. Displays the column information for a specific table.
    3. Shows useful metadata such as data types, nullability,
       and maximum character length.

System Views Used:
    - INFORMATION_SCHEMA.TABLES
    - INFORMATION_SCHEMA.COLUMNS
===============================================================================
*/

--=============================================================================
-- View All Tables in the Database
--=============================================================================

SELECT
    TABLE_CATALOG,
    TABLE_SCHEMA,
    TABLE_NAME,
    TABLE_TYPE
FROM INFORMATION_SCHEMA.TABLES;
GO

--=============================================================================
-- View Column Details for Customer Dimension
--=============================================================================

SELECT
    COLUMN_NAME,
    DATA_TYPE,
    IS_NULLABLE,
    CHARACTER_MAXIMUM_LENGTH
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'gold'
  AND TABLE_NAME = 'dim_customers';
GO