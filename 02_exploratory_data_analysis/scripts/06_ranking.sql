/*
==============================================================================
ranking
==============================================================================
Script Purpose:
    This script ranks products and customers based on revenue contribution
    and order activity to identify top and bottom performers.

Key Operations:
    - Identifies the top 5 products generating the highest revenue.
    - Identifies the 5 lowest-performing products by revenue.
    - Ranks the top 10 customers by total revenue generated.
    - Identifies the 3 customers with the fewest orders placed.
==============================================================================
*/

-- Which 5 products generate the highest revenue?
SELECT TOP 5
p.product_name,
SUM(s.sales_amount) total_sales
FROM gold.fact_sales s
LEFT JOIN gold.dim_products p
ON s.product_key = p.product_key
GROUP BY p.product_name
ORDER BY SUM(s.sales_amount) DESC

-- What are the 5 worst-performing products in terms of sales?
SELECT TOP 5
p.product_name,
SUM(s.sales_amount) total_sales
FROM gold.fact_sales s
LEFT JOIN gold.dim_products p
ON s.product_key = p.product_key
GROUP BY p.product_name
ORDER BY SUM(s.sales_amount) ASC

-- Find the top 10 customers who have generated the highest revenue
SELECT TOP 10
c.customer_key,
c.first_name,
c.last_name,
SUM(s.sales_amount) total_sales
FROM gold.fact_sales s
LEFT JOIN gold.dim_customers c
ON s.customer_key = c.customer_key
GROUP BY
c.customer_key,
c.first_name,
c.last_name
ORDER BY SUM(s.sales_amount) DESC

-- The 3 customers with the fewest orders placed
SELECT TOP 3
c.customer_key,
c.first_name,
c.last_name,
COUNT(DISTINCT order_number) total_orders
FROM gold.fact_sales s
LEFT JOIN gold.dim_customers c
ON s.customer_key = c.customer_key
GROUP BY
c.customer_key,
c.first_name,
c.last_name
ORDER BY COUNT(DISTINCT order_number) ASC
