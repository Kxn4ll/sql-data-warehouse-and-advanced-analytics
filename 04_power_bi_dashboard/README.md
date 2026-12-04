# Power BI Executive Sales, Customer & Margin Dashboard

## Project Overview

This project builds an interactive three-page Power BI executive dashboard on top of the Gold Layer from the SQL Data Warehouse project. Using a star-schema model and a cohesive purple-gradient visual theme, the report presents executive sales performance, customer value and retention behavior, and product revenue and margin dynamics with synchronized cross-page slicers.

## Dashboard Pages & Structure

The report is organized into three interactive pages:

| Page | Report Tab | Focus |
| :--- | :--- | :--- |
| 1. Executive Sales | `01_executive_sales.png` | Tracks overall sales revenue, order trends, and regional/time performance. |
| 2. Customer Insights | `02_customers.png` | Evaluates customer base activity, spend per customer, repeat purchase behavior, and top-value customers. |
| 3. Product & Margin Analysis | `03_product_margin.png` | Examines catalog breadth, unit volume, subcategory mix, and gross profit and margin performance across products. |

## Report Views & KPIs

### 1. Executive Sales
Provides a high-level view of business performance across time and geographies.
- Synchronized global slicers for **Year**, **Country**, and **Category**.
- Executive KPI cards and trend/regional visuals for top-line tracking.

![Executive Sales Dashboard](https://raw.githubusercontent.com/Kxn4ll/sql-data-warehouse-and-advanced-analytics/main/04_power_bi_dashboard/screenshots/01_executive_sales.png)

### 2. Customer Insights
Consolidates customer activity, spending efficiency, and loyalty metrics.
Key metrics and visuals include:
- **Active Customers**
- **Sales per Customer**
- **Repeat Customer Rate %**
- Top high-value customers table (with tie handling) alongside demographic and purchasing breakdowns.

![Customer Insights Dashboard](https://raw.githubusercontent.com/Kxn4ll/sql-data-warehouse-and-advanced-analytics/main/04_power_bi_dashboard/screenshots/02_customers.png)

### 3. Product & Margin Analysis
Evaluates SKU performance, sales volume, and profitability across categories and subcategories.
Key metrics and visuals include:
- **Active Products**
- **Total Quantity Sold**
- **Active Subcategories**
- Top products performance table, subcategory revenue vs. gross margin % combo chart, and category/subcategory profit distribution.

![Product and Margin Analysis Dashboard](https://raw.githubusercontent.com/Kxn4ll/sql-data-warehouse-and-advanced-analytics/main/04_power_bi_dashboard/screenshots/03_product_margin.png)

## Key BI & Modeling Concepts

The report demonstrates the application of:
- **Star-Schema Modeling:** Connecting fact and dimension tables from the Gold Layer.
- **DAX Measures:** Defining business KPIs and analytical metrics cleanly in a dedicated measures table.
- **Cross-Page Slicer Syncing:** Synchronizing filter selections (`Year`, `Country`, `Category`) across report pages.
- **Conditional Formatting & Visual Hierarchy:** Applying purple data bars, color gradients, and consistent card layouts for executive readability.

## Data Dependency

This project depends on the Gold Layer developed in the preceding Data Warehouse project.
It uses the following views:
- `gold.fact_sales`
- `gold.dim_customers`
- `gold.dim_products`

The Data Warehouse must be created and populated before refreshing or modeling the Power BI dataset.

## Execution

1. Complete the Data Warehouse project and ensure the Gold Layer views (`fact_sales`, `dim_customers`, `dim_products`) are available.
2. Connect Power BI Desktop to the SQL Server database containing the Gold Layer views.
3. Verify the star-schema relationships and refresh the dataset.
4. Open `sales_customer_product_dashboard.pbix` and navigate across **Executive Sales**, **Customer Insights**, and **Product & Margin Analysis**.

## Repository Structure

```text
04_power_bi_dashboard/
│
├── screenshots/
│   ├── 01_executive_sales.png
│   ├── 02_customers.png
│   └── 03_product_margin.png
│
├── README.md
└── sales_customer_product_dashboard.pbix
