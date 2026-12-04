# Advanced Analytics Using SQL

## Project Overview

This project applies advanced SQL techniques to analyze business performance, identify trends, evaluate customer and product behavior, and create reusable analytical reports.

Using the Gold Layer of the SQL Data Warehouse, the analysis covers time-based trends, cumulative performance, year-over-year comparisons, contribution analysis, and customer and product segmentation.

The project also creates two SQL views that consolidate customer-level and product-level metrics into structured reports.

## Analysis Workflow

The project is organized into seven SQL scripts:

| Stage | SQL Script | Analysis |
|---|---|---|
| 1. Change Over Time | `01_change_over_time.sql` | Analyzes monthly sales revenue, unique customers, and quantities sold to examine historical trends. |
| 2. Cumulative Analysis | `02_cumulative_analysis.sql` | Calculates monthly sales and running cumulative sales totals, resetting the cumulative calculation each calendar year. |
| 3. Performance Analysis | `03_performance_analysis.sql` | Evaluates yearly product sales against historical averages and previous-year performance. Identifies deviations and sales trends. |
| 4. Part-to-Whole Analysis | `04_part_to_whole_analysis.sql` | Examines product category contributions to overall sales and subcategory contributions to overall order counts. |
| 5. Data Segmentation | `05_data_segmentation.sql` | Groups products into cost ranges and customers into VIP, Regular, and New segments based on spending and purchase history. |
| 6. Customer Report | `06_customer_report.sql` | Creates a customer-level report containing demographic information, customer segments, purchasing metrics, recency, average order value, and average monthly spend. |
| 7. Product Report | `07_product_report.sql` | Creates a product-level report containing product classifications, sales performance, customer metrics, recency, average selling price, and revenue metrics. |

## Reporting Views

The project creates two analytical views in the Gold Layer:

### 1. Customer Report

**View:** `gold.report_customers`

Consolidates customer information and purchasing behavior into a single report.

Key metrics and attributes include:

- Customer name, age, and age group.
- Customer segment: VIP, Regular, or New.
- Total orders, sales, quantity purchased, and distinct products.
- Customer lifespan and recency.
- Average Order Value (AOV).
- Average Monthly Spend.

### 2. Product Report

**View:** `gold.report_products`

Consolidates product information and sales performance into a single report.

Key metrics and attributes include:

- Product name, category, subcategory, and cost.
- Product segment: High-Performer, Mid-Range, or Low-Performer.
- Total orders, sales, and quantity sold.
- Total unique customers.
- Product lifespan and recency.
- Average selling price.
- Average Order Revenue (AOR).
- Average Monthly Revenue.

## Key SQL Concepts

The scripts demonstrate the application of:

- **Common Table Expressions (CTEs):** Organizing multi-stage analytical queries.
- **Window Functions:** `SUM() OVER()`, `AVG() OVER()`, and `LAG()`.
- **Date Functions:** `DATETRUNC()`, `YEAR()`, `DATEDIFF()`, and `GETDATE()`.
- **Aggregations:** `SUM()`, `AVG()`, `COUNT()`, `MIN()`, and `MAX()`.
- **Conditional Logic:** `CASE WHEN` for segmentation and performance classification.
- **Joins:** Combining fact and dimension tables using `LEFT JOIN`.
- **Subqueries:** Calculating overall business totals for contribution analysis.
- **View Creation:** Creating reusable analytical views using `CREATE VIEW`.
- **Data Handling:** `CAST()`, `CONCAT()`, `ROUND()`, and `NULLIF()`.

## Database Dependency

This project depends on the Gold Layer developed in the preceding Data Warehouse project.

It uses the following views:

- `gold.fact_sales`
- `gold.dim_customers`
- `gold.dim_products`

The Data Warehouse must be created and populated before executing these scripts.

## Execution

1. Complete the [Data Warehouse project](../01_data_warehouse/README.md).
2. Ensure the Gold Layer tables and views are available in SQL Server.
3. Open SQL Server Management Studio (SSMS).
4. Connect to the relevant SQL Server instance and select the data warehouse database.
5. Execute scripts `01` to `05` for analytical queries.
6. Execute `06_customer_report.sql` and `07_product_report.sql` to create the reporting views.

## Repository Structure

```text
03_advanced_analytics/
│
├── scripts/
│   ├── 01_change_over_time.sql
│   ├── 02_cumulative_analysis.sql
│   ├── 03_performance_analysis.sql
│   ├── 04_part_to_whole_analysis.sql
│   ├── 05_data_segmentation.sql
│   ├── 06_customer_report.sql
│   └── 07_product_report.sql
│
└── README.md
```
