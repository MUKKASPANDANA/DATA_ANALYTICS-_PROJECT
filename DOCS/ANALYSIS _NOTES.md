# SQL Data Warehouse Analytics – Business Analysis Examples

## 1. Database Exploration

### Goal

Understand what data is available before starting analysis.

### Query

```sql
SELECT *
FROM INFORMATION_SCHEMA.TABLES;
```

### Example Output

| Table Name    |
| ------------- |
| dim_customers |
| dim_products  |
| fact_sales    |

Now we know our warehouse contains:

* Customer Dimension
* Product Dimension
* Sales Fact Table

---

# 2. Customer Country Analysis

### Business Question

Which countries have the highest number of customers?

### Query

```sql
SELECT
    country,
    COUNT(customer_key) AS total_customers
FROM gold.dim_customers
GROUP BY country
ORDER BY total_customers DESC;
```

### Example Output

| Country       | Customers |
| ------------- | --------: |
| Australia     |     8,541 |
| United States |     7,920 |
| Germany       |     6,483 |
| France        |     5,274 |

### Business Insight

Australia has the largest customer base.

Marketing campaigns can prioritise this region.

---

# 3. Product Category Analysis

### Business Question

Which product categories contain the most products?

### Query

```sql
SELECT
    category,
    COUNT(product_key)
FROM gold.dim_products
GROUP BY category;
```

### Example Output

| Category    | Products |
| ----------- | -------: |
| Bikes       |       97 |
| Accessories |       66 |
| Clothing    |       38 |

### Business Insight

The Bikes category has the largest product catalogue.

---

# 4. Revenue by Category

### Business Question

Which category generates the highest revenue?

### Query

```sql
SELECT
    category,
    SUM(sales_amount)
FROM ...
```

### Example Output

| Category    |    Revenue |
| ----------- | ---------: |
| Bikes       | 28,600,000 |
| Accessories |  6,200,000 |
| Clothing    |  3,900,000 |

### Business Insight

Although Accessories have many products, Bikes generate significantly more revenue.

---

# 5. Top Products

### Business Question

Which products generate the most revenue?

### Example Output

| Rank | Product            | Revenue |
| ---: | ------------------ | ------: |
|    1 | Mountain Bike X100 | 845,000 |
|    2 | Road Bike R500     | 812,000 |
|    3 | Touring Bike T700  | 801,000 |
|    4 | Helmet Pro         | 520,000 |
|    5 | Racing Bike S900   | 498,000 |

### Business Insight

These products are the primary revenue drivers and should remain well stocked.

---

# 6. Customer Segmentation

### Business Question

How can customers be grouped?

| Segment | Criteria                                      |
| ------- | --------------------------------------------- |
| VIP     | More than 12 months and spending above €5,000 |
| Regular | More than 12 months and spending up to €5,000 |
| New     | Less than 12 months                           |

### Example Output

| Segment | Customers |
| ------- | --------: |
| VIP     |       523 |
| Regular |     3,781 |
| New     |     1,429 |

### Business Insight

VIP customers represent a smaller group but contribute significantly to revenue.

---

# 7. Sales Trend

### Business Question

How are sales changing over time?

| Month |   Sales |
| ----- | ------: |
| Jan   | 420,000 |
| Feb   | 455,000 |
| Mar   | 501,000 |
| Apr   | 482,000 |
| May   | 538,000 |

### Business Insight

Sales are generally increasing month by month, indicating business growth.

---

# 8. Running Total

| Year |     Sales | Running Total |
| ---: | --------: | ------------: |
| 2021 | 4,500,000 |     4,500,000 |
| 2022 | 5,100,000 |     9,600,000 |
| 2023 | 6,000,000 |    15,600,000 |

### Business Insight

The cumulative revenue shows steady long-term business growth.

---

# 9. Year-over-Year Performance

| Product            |    2022 |    2023 | Change   |
| ------------------ | ------: | ------: | -------- |
| Mountain Bike X100 | 720,000 | 845,000 | Increase |
| Helmet Pro         | 610,000 | 520,000 | Decrease |

### Business Insight

Some products continue to grow while others may require promotional strategies or redesign.

---

# 10. Contribution Analysis

### Business Question

What percentage of total revenue comes from each category?

| Category    |    Revenue | Contribution |
| ----------- | ---------: | -----------: |
| Bikes       | 28,600,000 |        74.5% |
| Accessories |  6,200,000 |        16.1% |
| Clothing    |  3,600,000 |         9.4% |

### Business Insight

Nearly three-quarters of revenue comes from the Bikes category, making it the most critical business segment.

---

# Overall Business Findings

* Australia has the highest number of customers.
* Bikes generate the highest revenue.
* A small number of products contribute a large share of total sales.
* VIP customers generate significant business value.
* Revenue has grown consistently over the years.
* Most revenue comes from the Bikes category.
* SQL window functions enabled trend, ranking, and cumulative analyses without exporting data to external tools.

