/*
==============================================================================
cumulative_analysis
==============================================================================
Script Purpose:
    This script analyzes cumulative sales performance over time by calculating
    monthly sales and their running total within each calendar year.

Key Operations:
    - Aggregates total sales revenue at the monthly level.
    - Calculates the cumulative sales using a window function.
    - Resets the running total at the beginning of each calendar year.
    - Excludes records with missing order dates.
    - Sorts results chronologically to track sales progression.
==============================================================================
*/


-- Calculate the total sales per month 
-- and the running total of sales over time.


SELECT
*,
-- Window Function
SUM (total_sales) OVER (PARTITION BY DATETRUNC (YEAR, order_year_month) ORDER BY order_year_month ASC ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) cum_total_sales
FROM
(
	SELECT
	DATETRUNC (month, order_date) order_year_month,
	SUM (sales_amount) total_sales
	FROM gold.fact_sales
	WHERE order_date IS NOT NULL
	GROUP BY DATETRUNC (month, order_date)
)t 
ORDER BY order_year_month
