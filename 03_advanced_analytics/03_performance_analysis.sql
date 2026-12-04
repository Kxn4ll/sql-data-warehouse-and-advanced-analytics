/*
==============================================================================
performance_analysis
==============================================================================
Script Purpose:
    This script evaluates yearly product sales performance by comparing
    current sales against historical averages and previous year's sales
    to identify performance deviations and growth trends.

Key Operations:
    - Aggregates yearly sales revenue for each product using a CTE.
    - Calculates the average yearly sales for each product.
    - Measures deviations from average sales and classifies performance.
    - Retrieves previous year's sales using the LAG window function.
    - Calculates year-over-year sales differences.
    - Classifies sales trends as increasing, decreasing, or unchanged.
==============================================================================
*/


-- Analyze the yearly performance of products
-- by comparing each product's sales to both
-- its average sales performance and the previous year's sales.

WITH yearly_product_sales AS (
SELECT
YEAR(s.order_date) AS order_year,
p.product_name,
SUM(s.sales_amount) AS current_sales
FROM gold.fact_sales s
LEFT JOIN gold.dim_products p
ON s.product_key = p.product_key
WHERE s.order_date IS NOT NULL
GROUP BY
YEAR(s.order_date),
p.product_name
)

SELECT
order_year,
product_name,
current_sales,
AVG(current_sales) OVER (PARTITION BY product_name) avg_sales,
current_sales - AVG(current_sales) OVER (PARTITION BY product_name) deviation_from_avg,
CASE WHEN current_sales - AVG(current_sales) OVER (PARTITION BY product_name) > 0 THEN 'Above Avg'
	 WHEN current_sales - AVG(current_sales) OVER (PARTITION BY product_name) < 0 THEN 'Below Avg'
	 ELSE 'Avg'
END Avg_flagged,
LAG (current_sales) OVER (PARTITION BY product_name ORDER BY order_year) py_sales,
current_sales - LAG (current_sales) OVER (PARTITION BY product_name ORDER BY order_year) diff_from_py,
CASE WHEN current_sales - LAG (current_sales) OVER (PARTITION BY product_name ORDER BY order_year) > 0 THEN 'Increasing'
	 WHEN current_sales - LAG (current_sales) OVER (PARTITION BY product_name ORDER BY order_year) < 0 THEN 'Decreasing'
	 ELSE 'No Change'
END change_from_py
FROM yearly_product_sales
ORDER BY 2, 1
