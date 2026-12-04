/*
==============================================================================
dimensions_exploration
==============================================================================
Script Purpose:
    This script explores categorical attributes in the dimension tables to
    understand the available customer and product classifications.

Key Operations:
    - Retrieves all distinct countries represented in the customer dimension.
    - Explores product categories, subcategories, and product names.
    - Sorts product classifications alphabetically for easier inspection.
==============================================================================
*/

-- Explore All Countries our customers come from.
SELECT DISTINCT country from gold.dim_customers

-- Explore all Categories "The major Divisions"
SELECT DISTINCT category, subcategory, product_name FROM gold.dim_products
ORDER BY 1,2,3
