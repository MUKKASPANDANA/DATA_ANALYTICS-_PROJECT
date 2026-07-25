/*
===============================================================================
Create Database, Schema & Load Gold Layer
===============================================================================
Script Purpose:
    This script performs the following tasks:

    1. Checks whether the 'DataWarehouseAnalytics' database exists.
    2. Drops the database if it already exists.
    3. Creates a fresh database.
    4. Creates the Gold schema.
    5. Creates Gold dimension and fact tables.
    6. Imports data from CSV files into the Gold layer.

Warning:
    Executing this script will permanently delete the existing
    'DataWarehouseAnalytics' database along with all its data.

    Make sure you have a backup before running this script.
===============================================================================
*/

--=============================================================================
-- Create Database
--=============================================================================

USE master;
GO

IF EXISTS (
    SELECT 1
    FROM sys.databases
    WHERE name = 'DataWarehouseAnalytics'
)
BEGIN
    ALTER DATABASE DataWarehouseAnalytics
    SET SINGLE_USER WITH ROLLBACK IMMEDIATE;

    DROP DATABASE DataWarehouseAnalytics;
END;
GO

CREATE DATABASE DataWarehouseAnalytics;
GO

USE DataWarehouseAnalytics;
GO

--=============================================================================
-- Create Gold Schema
--=============================================================================

CREATE SCHEMA gold;
GO

--=============================================================================
-- Create Customer Dimension
--=============================================================================

CREATE TABLE gold.dim_customers
(
    customer_key       INT,
    customer_id        INT,
    customer_number    NVARCHAR(50),
    first_name         NVARCHAR(50),
    last_name          NVARCHAR(50),
    country            NVARCHAR(50),
    marital_status     NVARCHAR(50),
    gender             NVARCHAR(50),
    birthdate          DATE,
    create_date        DATE
);
GO

--=============================================================================
-- Create Product Dimension
--=============================================================================

CREATE TABLE gold.dim_products
(
    product_key        INT,
    product_id         INT,
    product_number     NVARCHAR(50),
    product_name       NVARCHAR(50),
    category_id        NVARCHAR(50),
    category           NVARCHAR(50),
    subcategory        NVARCHAR(50),
    maintenance        NVARCHAR(50),
    cost               INT,
    product_line       NVARCHAR(50),
    start_date         DATE
);
GO

--=============================================================================
-- Create Sales Fact Table
--=============================================================================

CREATE TABLE gold.fact_sales
(
    order_number       NVARCHAR(50),
    product_key        INT,
    customer_key       INT,
    order_date         DATE,
    shipping_date      DATE,
    due_date           DATE,
    sales_amount       INT,
    quantity           TINYINT,
    price              INT
);
GO

--=============================================================================
-- Load Customer Dimension
--=============================================================================

TRUNCATE TABLE gold.dim_customers;
GO

BULK INSERT gold.dim_customers
FROM 'C:\sql\sql-data-analytics-project\datasets\csv-files\gold.dim_customers.csv'
WITH
(
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    TABLOCK
);
GO

--=============================================================================
-- Load Product Dimension
--=============================================================================

TRUNCATE TABLE gold.dim_products;
GO

BULK INSERT gold.dim_products
FROM 'C:\sql\sql-data-analytics-project\datasets\csv-files\gold.dim_products.csv'
WITH
(
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    TABLOCK
);
GO

--=============================================================================
-- Load Sales Fact Table
--=============================================================================

TRUNCATE TABLE gold.fact_sales;
GO

BULK INSERT gold.fact_sales
FROM 'C:\sql\sql-data-analytics-project\datasets\csv-files\gold.fact_sales.csv'
WITH
(
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    TABLOCK
);
GO