# 📊 SQL Data Warehouse Analytics Project

An end-to-end SQL Data Warehouse and Business Analytics project built using **Microsoft SQL Server**. This project demonstrates how raw business data can be organized into a dimensional model and analyzed using SQL to answer real-world business questions.

---

## 📌 Project Overview

The project simulates a retail sales environment where customer, product, and sales data are stored in a **Star Schema** consisting of two dimension tables and one fact table.

Using SQL, various business analyses are performed, including:

- Database Exploration
- Business KPI Calculation
- Customer Analysis
- Product Analysis
- Revenue Analysis
- Time-Series Analysis
- Ranking Analysis
- Customer Segmentation
- Product Segmentation
- Year-over-Year Performance Analysis
- Part-to-Whole Analysis

The objective is to transform transactional data into meaningful business insights using only SQL.

---

# 🏗 Project Architecture

```
                    Data Warehouse (Gold Layer)

                  +-------------------------+
                  |     dim_customers       |
                  +-------------------------+
                             |
                             |
                             |
+-------------------------+  |
|     dim_products        |--|------+
+-------------------------+         |
                                    |
                                    |
                         +----------------------+
                         |     fact_sales       |
                         +----------------------+
```

---

# 📂 Repository Structure

```
sql-data-analytics-project
│
├── datasets/
│   └── csv-files/
│
├── scripts/
│   ├── 01-init_database.sql
│   ├── 02-database_exploration.sql
│   ├── 03-dimensions_exploration.sql
│   ├── 04-date_range_exploration.sql
│   ├── 05-measures_exploration.sql
│   ├── 06-magnitude_analysis.sql
│   ├── 07-ranking_analysis.sql
│   ├── 08-change_over_time_analysis.sql
│   ├── 09-cumulative_analysis.sql
│   ├── 10-performance_analysis.sql
│   ├── 11-data_segmentation.sql
│   ├── 12-part_to_whole_analysis.sql
│   ├── 13-report_customers.sql
│   └── 14-report_products.sql
│
├── docs/
│   └── ANALYSIS_NOTES.md
│
└── README.md
```

---

# 🗄 Database Schema

### Dimension Tables

| Table | Description |
|--------|-------------|
| **dim_customers** | Customer details such as name, country, gender and birthdate |
| **dim_products** | Product information including category, subcategory and cost |

### Fact Table

| Table | Description |
|--------|-------------|
| **fact_sales** | Stores every sales transaction including quantity, revenue and order dates |

---

# 🛠 Technologies Used

- Microsoft SQL Server
- SQL Server Management Studio (SSMS)
- T-SQL
- CSV Files
- Git
- GitHub

---

# 🚀 Project Workflow

### Step 1 — Database Initialization

- Create Database
- Create Gold Schema
- Create Tables
- Load CSV Files

---

### Step 2 — Database Exploration

- Explore database tables
- Explore columns
- Understand table structure

---

### Step 3 — Dimension Exploration

- Customer Countries
- Product Categories
- Product Hierarchy

---

### Step 4 — Date Range Exploration

- First Order Date
- Last Order Date
- Customer Age Range
- Sales Period

---

### Step 5 — Business Measures

Calculated:

- Total Sales
- Total Orders
- Total Customers
- Active Customers
- Total Products
- Total Quantity
- Average Selling Price

---

### Step 6 — Magnitude Analysis

Analysed

- Customers by Country
- Customers by Gender
- Products by Category
- Revenue by Category
- Revenue by Customer
- Quantity Sold by Country

---

### Step 7 — Ranking Analysis

Generated reports for

- Top 5 Products
- Bottom 5 Products
- Top Customers
- Customers with Lowest Orders

---

### Step 8 — Change Over Time Analysis

Analysed

- Monthly Sales
- Yearly Sales
- Customer Growth
- Quantity Growth

---

### Step 9 — Cumulative Analysis

Generated

- Running Total Sales
- Moving Average Price

---

### Step 10 — Performance Analysis

Compared

- Current Year Sales
- Previous Year Sales
- Average Product Sales

Performed

- Year-over-Year Analysis
- Product Performance Analysis

---

### Step 11 — Data Segmentation

#### Product Segments

- Below 100
- 100–500
- 500–1000
- Above 1000

#### Customer Segments

- VIP
- Regular
- New

---

### Step 12 — Part-to-Whole Analysis

Calculated

- Category Revenue
- Overall Revenue
- Contribution Percentage

---

### Step 13 — Business Reports

Generated reusable SQL reports for

- Customer Report
- Product Report

---

# 📊 SQL Skills Demonstrated

## SQL Fundamentals

- SELECT
- WHERE
- DISTINCT
- ORDER BY
- GROUP BY
- HAVING

---

## Aggregate Functions

- COUNT()
- SUM()
- AVG()
- MIN()
- MAX()

---

## Joins

- LEFT JOIN
- INNER JOIN

---

## Window Functions

- RANK()
- LAG()
- SUM() OVER()
- AVG() OVER()

---

## Date Functions

- YEAR()
- MONTH()
- DATETRUNC()
- DATEDIFF()
- FORMAT()

---

## Advanced SQL

- CASE
- CTE (WITH)
- UNION ALL
- Subqueries

---
