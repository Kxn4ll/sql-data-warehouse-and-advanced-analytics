/*
==============================================================================
change_over_time
==============================================================================
Script Purpose:
    This script analyzes business performance over time by aggregating key
    sales metrics at the monthly level to identify historical trends.

Key Operations:
    - Aggregates sales revenue by month.
    - Calculates the number of unique customers per month.
    - Calculates the total quantity of items sold per month.
    - Excludes records with missing order dates.
    - Sorts results chronologically to facilitate trend analysis.
==============================================================================
*/

-- Analyse Sales Performance Over Time.
SELECT
DATETRUNC (month,order_date) order_year_month,
SUM(sales_amount) total_sales,
COUNT(DISTINCT customer_key) total_customer,
SUM (quantity) total_quantity
FROM gold.fact_sales
WHERE order_date IS NOT NULL
GROUP BY DATETRUNC (month,order_date)
ORDER BY DATETRUNC (month,order_date)
