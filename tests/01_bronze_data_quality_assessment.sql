/*
==============================================================================
Quality Assessment
==============================================================================
Script Purpose:
This script performs various quality checks to identify data quality issues
in the raw data ingested into the 'bronze' layer. It includes checks for:
- Null or duplicate primary keys.
- Unwanted spaces in string fields.
- Data standardization and consistency.
- Invalid date ranges and orders.
- Data consistency between related fields.

Usage Notes:
	-Run these scripts to identify data quality issues in the bronze layer (Raw data).
*/


--====================================================================
--Checking bronze.crm_cust_info
--====================================================================

-- Check for Nulls or Duplicates in Primary Key
-- Expectation: No Result

SELECT
cst_id,
COUNT (*)
FROM bronze.crm_cust_info
Group By cst_id
Having COUNT (*) > 1 OR cst_id IS NULL

-- Check for Unwanted Spaces
-- Expectation: No Results
SELECT cst_firstname
FROM bronze.crm_cust_info
Where cst_firstname != Trim(cst_firstname)

SELECT cst_lastname
FROM bronze.crm_cust_info
Where cst_lastname != Trim(cst_lastname)

-- Data Standardization & Consistency
SELECT DISTINCT cst_gndr
FROM bronze.crm_cust_info

SELECT DISTINCT cst_marital_status
FROM bronze.crm_cust_info

--====================================================================
--Checking bronze.crm_prd_info
--====================================================================

-- Check for NULLs or Duplicates in Primary Key
-- Expectation: No Results

SELECT
prd_id,
COUNT (*)
FROM bronze.crm_prd_info
GROUP BY prd_id
HAVING COUNT (*) > 1 OR prd_id IS NULL

-- Check for Unwanted Spaces
-- Expectation: No Results
SELECT prd_nm
FROM bronze.crm_prd_info
WHERE prd_nm != TRIM (prd_nm)

--Check for NULLs or Negative Numbers
-- Expectation: No Results
SELECT prd_cost
FROM bronze.crm_prd_info
WHERE prd_cost < 0 OR prd_cost IS NULL

-- Data Standardization & Consistency
SELECT DISTINCT prd_line
FROM bronze.crm_prd_info

-- Check for Invalid Date Orders
SELECT
*
FROM bronze.crm_prd_info
WHERE prd_end_dt < prd_start_dt

--====================================================================
--Checking bronze.crm_sales_details
--====================================================================

-- Check for Unmatched Rows between sales and previously cleaned silver tables
-- Expectation: No Results

Select
*
From bronze.crm_sales_details
Where sls_prd_key NOT IN (Select prd_key from silver.crm_prd_info)

Select
*
From bronze.crm_sales_details
Where sls_cust_id NOT IN (Select cst_id from silver.crm_cust_info)

-- Check for Invalid Dates
SELECT
NULLIF (sls_order_dt, 0) sls_order_dt
FROM bronze.crm_sales_details
Where sls_order_dt <= 0 
OR LEN(sls_order_dt) != 8
OR sls_order_dt > 20260101
OR sls_order_dt < 20000101

SELECT
NULLIF (sls_ship_dt, 0) sls_ship_dt
FROM bronze.crm_sales_details
Where sls_ship_dt <= 0 
OR LEN(sls_ship_dt) != 8
OR sls_ship_dt > 20260101
OR sls_ship_dt < 20000101

SELECT
NULLIF (sls_due_dt, 0) sls_due_dt
FROM bronze.crm_sales_details
Where sls_due_dt <= 0 
OR LEN(sls_due_dt) != 8
OR sls_due_dt > 20260101
OR sls_due_dt < 20000101

-- Check for Invalid Date Orders (Order Date > Shipping/Due Dates)
-- Expectation: No Results
SELECT
*
FROM
bronze.crm_sales_details
WHERE sls_order_dt > sls_ship_dt OR sls_order_dt > sls_due_dt

-- Check Data Consistency: Between Sales, Quantity, and Price
-->> Sales =  Quantity * Price
-->> Values must not be NULL, zero, or Negative.

SELECT DISTINCT
sls_sales AS old_sls_sales,
sls_quantity,
sls_price AS old_sls_price,

-- Building Transformation Logic---------------------------------------
CASE WHEN sls_sales IS NULL OR sls_sales <= 0 OR sls_sales != ABS(sls_price) * sls_quantity
		THEN ABS(sls_price) * sls_quantity
	 ELSE sls_sales
END sls_sales,

CASE WHEN sls_price IS NULL OR sls_price <= 0 
		THEN sls_sales/NULLIF(sls_quantity, 0)
	 ELSE sls_price
END sls_price
------------------------------------------------------------------------
FROM bronze.crm_sales_details
WHERE sls_sales != sls_price * sls_quantity
OR sls_sales IS NULL
OR sls_quantity IS NULL
OR sls_price IS NULL
OR sls_sales <= 0
OR sls_quantity <= 0
OR sls_price <= 0
ORDER BY sls_sales, sls_quantity, sls_price


--====================================================================
--Checking bronze.erp_cust_az12
--====================================================================

-- Check for Unmatched Rows between bronze.erp_cust_az12 and previously cleaned silver tables
-- Expectation: No Results

Select
*
from bronze.erp_cust_az12
WHERE cid NOT IN (SELECT cst_key from silver.crm_cust_info)

--Identify Out-of-Range Dates
-- Expectation: No Results
SELECT DISTINCT
bdate
FROM bronze.erp_cust_az12
WHERE bdate > GETDATE()


--Data Standardization & Consistency
SELECT DISTINCT
gen,

--Building Transformation Logic-------------------------------------
CASE WHEN UPPER(TRIM(gen)) IN ('F','FEMALE') THEN 'Female'
	 WHEN UPPER(TRIM(gen)) IN ('M','MALE') THEN 'Male'
	 ELSE 'Unknown'
END gen
--------------------------------------------------------------------
FROM bronze.erp_cust_az12
 

--=====================================================================
--Checking bronze.erp_loc_a101
--=====================================================================

-- Check for Unmatched Rows between bronze.erp_loc_a101 and previously cleaned silver tables
-- Expectation: No Results
SELECT
cid,
cntry
FROM bronze.erp_loc_a101
WHERE cid NOT IN (SELECT cst_key FROM silver.crm_cust_info)

--Data Standardization & Consistency
SELECT DISTINCT
cntry
FROM bronze.erp_loc_a101

--=====================================================================
--Checking bronze.erp_px_cat_g1v2
--=====================================================================
-- Check for Unmatched Rows between bronze.erp_cust_az12 and previously cleaned silver tables
-- Expectation: No Results
SELECT * 
FROM bronze.erp_px_cat_g1v2
WHERE NOT EXISTS (SELECT prd_key FROM silver.crm_prd_info)

--Check for unwanted Spaces
--Expection: No Results

SELECT * 
FROM bronze.erp_px_cat_g1v2
WHERE TRIM(id) != id
OR TRIM(cat) != cat
OR TRIM(subcat) != subcat
OR TRIM(maintainance) != maintainance

--Data Standardization & Consistency
SELECT DISTINCT
cat
FROM bronze.erp_px_cat_g1v2

SELECT DISTINCT
subcat
FROM bronze.erp_px_cat_g1v2

SELECT DISTINCT
maintainance
FROM bronze.erp_px_cat_g1v2
