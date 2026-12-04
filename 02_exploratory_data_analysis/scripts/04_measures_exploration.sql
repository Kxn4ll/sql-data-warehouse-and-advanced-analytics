/*
==============================================================================
measures_exploration
==============================================================================
Script Purpose:
    This script calculates key business metrics and consolidates them into
    a single report to provide an overview of overall business performance.

Key Operations:
    - Calculates total sales revenue and quantity sold.
    - Determines the average selling price.
    - Counts distinct orders and total products.
    - Calculates the total number of customers and customers who placed orders.
    - Generates a consolidated report of key business metrics using UNION ALL.
==============================================================================
*/


-- Find the Total Sales
SELECT SUM (sales_amount) AS total_sales FROM gold.fact_sales

-- Find how many items are sold
SELECT SUM (quantity) AS total_quantity FROM gold.fact_sales

-- Find the average selling price
SELECT AVG (price) AS avg_price FROM gold.fact_sales

-- Find the Total number of Orders
SELECT COUNT (DISTINCT order_number) AS total_orders FROM gold.fact_sales

-- Find the total number of products
SELECT COUNT (product_name) AS total_product FROM gold.dim_products
SELECT COUNT (DISTINCT product_key) AS total_product FROM gold.dim_products

-- Find the total number of customers
SELECT COUNT (customer_key) AS total_customer FROM gold.dim_customers

-- Find the total number of customers that has placed an order
SELECT COUNT (DISTINCT customer_key) AS total_customer FROM gold.fact_sales


-- Generate a Report that shows all key metrics of the business

SELECT 'Total Sales' AS measure_name, SUM(sales_amount) AS measure_value FROM gold. fact_sales
UNION ALL
SELECT 'Total Quantity', SUM(quantity) FROM gold. fact_sales
UNION ALL
SELECT 'Average Price', AVG(price) FROM gold. fact_sales
UNION ALL
SELECT 'Total Nr. Orders', COUNT(DISTINCT order_number) FROM gold. fact_sales
UNION ALL
SELECT 'Total Nr. Products', COUNT(product_name) FROM gold. dim_products
UNION ALL
SELECT 'Total Nr. Customers', COUNT(customer_key) FROM gold.dim_customers
