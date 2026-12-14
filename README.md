# Task 3: SQL for Data Analysis (Ecommerce Database)

## Overview
Created a relational **Ecommerce SQLite Database** (`ecommerce.db`) and executed analytical SQL queries (`ecommerce_queries.sql`) covering filtering, joins, subqueries, aggregations, views, and index optimization.

## Queries & Concepts Covered
- **Schema & Data:** Normalized `customers`, `products`, `orders`, and `order_items` tables.
- **Filtering & Aggregation:** `SELECT`, `WHERE`, `GROUP BY`, `ORDER BY`, `SUM()`, and `AVG()` to calculate completed revenue by product category.
- **Joins:** `INNER JOIN` for order line items and `LEFT JOIN` to retain customers with zero completed orders.
- **Subqueries:** Nested subquery with `HAVING` to identify high-value customers spending above average.
- **Views & Optimization:** Created `customer_revenue_view` for reusable reporting and added indexes on foreign keys (`customer_id`, `order_id`, `product_id`).

## Files Included
- `ecommerce_queries.sql` — All SQL DDL & analytical queries
- `ecommerce.db` — SQLite database file
- `query_outputs.txt` — Terminal output of all queries
- `output_screenshot.png` — Screenshot of SQL query execution results
