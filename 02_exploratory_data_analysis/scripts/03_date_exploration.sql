/*
==============================================================================
date_exploration
==============================================================================
Script Purpose:
    This script explores date-related attributes to understand the historical
    sales coverage and customer age distribution.

Key Operations:
    - Identifies the earliest and latest order dates.
    - Calculates the number of years covered by available sales data.
    - Identifies the oldest and youngest customer birthdates.
    - Calculates the ages of the oldest and youngest customers.
==============================================================================
*/


-- Find the date of first and last order
-- How many years of sales are available?
SELECT
MIN(order_date) first_order_date,
MAX(order_date) last_order_date,
DATEDIFF(year,MIN(order_date),MAX(order_date)) order_range_years
FROM gold.fact_sales

-- Find the youngest and oldest customer
SELECT
MIN(birthdate) oldest_birthdate,
DATEDIFF(year, MIN(birthdate), GETDATE()) oldest_customer_age,
MAX(birthdate) youngest_birthdate,
DATEDIFF(year, MAX(birthdate), GETDATE()) youngest_customer_age
FROM gold.dim_customers
