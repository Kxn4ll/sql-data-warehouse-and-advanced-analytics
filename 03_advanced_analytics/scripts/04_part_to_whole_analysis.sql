/*
==============================================================================
part_to_whole_analysis
==============================================================================
Script Purpose:
    This script analyzes the contribution of individual product categories
    and subcategories to overall business sales and order quantities.

Key Operations:
    - Calculates total sales revenue by product category.
    - Determines each category's percentage contribution to overall sales.
    - Calculates total order quantities by product subcategory.
    - Determines each subcategory's percentage contribution to the overall
      quantity.
    - Ranks categories and subcategories by their respective contributions.
==============================================================================
*/


-- Which Category contributes the most to Overall sales?
SELECT
p.category,
SUM(s.sales_amount) total_sales,
(SELECT SUM(sales_amount) FROM gold.fact_sales) overall_sales,
CONCAT (CAST(100.00 * SUM(s.sales_amount) /(SELECT SUM(sales_amount) FROM gold.fact_sales) AS DECIMAL (10,2)),'%')percent_of_total
FROM gold.fact_sales s
LEFT JOIN gold.dim_products p
ON p.product_key = s.product_key
GROUP BY p.category
ORDER BY SUM(s.sales_amount) DESC

-- Which subategory contributes the most to Overall quantities sold?
SELECT
p.subcategory,
COUNT(s.order_number) total_quantities,
(SELECT COUNT(sales_amount) FROM gold.fact_sales) overall_total_quantities,
CONCAT (CAST(100.00 * COUNT(s.order_number) /(SELECT COUNT(sales_amount) FROM gold.fact_sales) AS DECIMAL (10,2)),'%') percent_of_total
FROM gold.fact_sales s
LEFT JOIN gold.dim_products p
ON p.product_key = s.product_key
GROUP BY p.subcategory
ORDER BY COUNT(s.order_number) DESC

