/*
==============================================================================
data_segmentation
==============================================================================
Script Purpose:
    This script segments products based on cost ranges and customers based
    on spending behavior and purchase history to analyze their distribution
    across predefined business segments.

Key Operations:
    - Classifies products into predefined cost ranges using CASE expressions.
    - Calculates the number of products in each cost segment.
    - Aggregates customer spending and purchase history using a CTE.
    - Classifies customers into VIP, Regular, and New segments based on
      spending thresholds and customer lifespan.
    - Calculates the total number of customers in each segment.
==============================================================================
*/



/*Segment products into cost ranges and
count how many products fall into each segment*/

WITH product_segments AS (
SELECT
product_key,
product_name,
cost,
CASE WHEN cost < 100 THEN 'Below 100'
WHEN cost BETWEEN 100 AND 500 THEN '100-500'
WHEN cost BETWEEN 500 AND 1000 THEN '500-1000'
ELSE 'Above 1000'
END cost_range
FROM gold.dim_products)

SELECT
cost_range,
COUNT (*) total_products
FROM product_segments
GROUP BY cost_range
ORDER BY COUNT (*) DESC;


/*Group customers into three segments based on their spending behavior:
- VIP: Customers with at least 12 months of history and spending more than $5,000.
- Regular: Customers with at least 12 months of history but spending $5,000 or less.
- New: Customers with a lifespan less than 12 months.
And find the total number of customers by each group
*/

WITH customer_spending AS (
SELECT
c.customer_key,
SUM(s.sales_amount) total_spending,
MIN (s.order_date) first_order,
MAX (s.order_date) last_order,
DATEDIFF (month, MIN (s.order_date) ,MAX (s.order_date)) lifespan
FROM gold.fact_sales s
LEFT JOIN gold.dim_customers c
ON c.customer_key = s.customer_key
GROUP BY c.customer_key
)

SELECT
CASE WHEN lifespan >= 12 AND total_spending > 5000 THEN 'VIP'
	 WHEN lifespan >= 12 AND total_spending <= 5000 THEN 'Regular'
	 ELSE 'New'
END customer_segment,
COUNT (customer_key) customer_count
FROM customer_spending
GROUP BY
CASE WHEN lifespan >= 12 AND total_spending > 5000 THEN 'VIP'
	 WHEN lifespan >= 12 AND total_spending <= 5000 THEN 'Regular'
	 ELSE 'New'
END
