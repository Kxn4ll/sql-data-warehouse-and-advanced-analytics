# Exploratory Data Analysis (EDA) Using SQL

## Project Overview

This project explores the Gold Layer of the SQL Data Warehouse to understand the underlying business data and identify patterns across customers, products, and sales.

Using SQL Server, the analysis progresses from database exploration and dimension profiling to business metric calculations, magnitude analysis, and ranking.

The objective is to establish a clear understanding of the data and its key business metrics before moving into advanced analytics.

## Analysis Workflow

The analysis is organized into six stages:

| Stage | SQL Script | Analysis |
|---|---|---|
| 1. Database Exploration | `01_database_exploration.sql` | Examines database tables, columns, and metadata using `INFORMATION_SCHEMA`. |
| 2. Dimensions Exploration | `02_dimensions_exploration.sql` | Identifies distinct customer countries and explores product categories, subcategories, and names. |
| 3. Date Exploration | `03_date_exploration.sql` | Determines the historical sales period and examines customer age distribution. |
| 4. Measures Exploration | `04_measures_exploration.sql` | Calculates key business metrics, including sales, quantity, average price, orders, products, and customers. |
| 5. Magnitude Analysis | `05_magnitude.sql` | Compares customer, product, revenue, and sales quantity distributions across different dimensions. |
| 6. Ranking Analysis | `06_ranking.sql` | Identifies top-performing products and customers, along with products and customers at the lower end of the rankings. |

## Key SQL Concepts

The scripts demonstrate the application of the following SQL concepts:

- **Database Metadata:** `INFORMATION_SCHEMA.TABLES`, `INFORMATION_SCHEMA.COLUMNS`
- **Data Exploration:** `DISTINCT`, `ORDER BY`
- **Date Analysis:** `MIN()`, `MAX()`, `DATEDIFF()`, `GETDATE()`
- **Business Metrics:** `SUM()`, `AVG()`, `COUNT()`, `COUNT(DISTINCT)`
- **Aggregations:** `GROUP BY`
- **Data Integration:** `LEFT JOIN`
- **Ranking and Filtering:** `TOP`
- **Combined Metric Reporting:** `UNION ALL`

## Database Dependency

This analysis uses the Gold Layer created in the preceding Data Warehouse project.

The queries reference the following analytical views:

- `gold.dim_customers`
- `gold.dim_products`
- `gold.fact_sales`

The data warehouse must be created and populated before executing these scripts.

## Execution

1. Complete the [Data Warehouse project](../01_data_warehouse/README.md) and ensure the Gold Layer views are available.
2. Open SQL Server Management Studio (SSMS).
3. Connect to the SQL Server instance containing the data warehouse.
4. Select the appropriate database.
5. Execute the six scripts in numerical order.

## Repository Structure

```text
02_exploratory_data_analysis/
│
├── scripts/
│   ├── 01_database_exploration.sql
│   ├── 02_dimensions_exploration.sql
│   ├── 03_date_exploration.sql
│   ├── 04_measures_exploration.sql
│   ├── 05_magnitude.sql
│   └── 06_ranking.sql
│
└── README.md
```


