# SQL Data Warehouse

## Project Overview

This project demonstrates the development of a modern data warehouse using **Microsoft SQL Server**, implementing an end-to-end ELT pipeline to consolidate, cleanse, transform, and model data from multiple source systems.

The warehouse integrates data from CRM (Customer Relationship Management) and ERP (Enterprise Resource Planning) systems into a centralized analytical environment using the **Medallion Architecture**.

The implementation follows three processing layers: Bronze, Silver, and Gold. Each layer serves a distinct purpose, progressively transforming raw source data into structured, business-ready datasets for analytical applications.

## Architecture

The data warehouse follows a Medallion Architecture consisting of three layers:

| Layer | Description |
|---|---|
| **Bronze** | Stores raw data ingested from CRM and ERP source files without applying business transformations. |
| **Silver** | Cleanses, standardizes, validates, and transforms the raw data to improve consistency and reliability. |
| **Gold** | Contains analytical views organized into a Star Schema, providing business-ready datasets for reporting and analysis. |

### Data Architecture

![Data Architecture](docs/data_architecture.png)

### Data Flow

![Data Flow Diagram](docs/data_flow_diagram.png)

### Data Integration

![Data Integration](docs/data_integration.png)

### Data Model

![Data Model](docs/data_model.png)

## Data Sources

The warehouse integrates six CSV files from two source systems:

### CRM System

- `cust_info.csv` - Customer information.
- `prd_info.csv` - Product information.
- `sales_details.csv` - Sales transaction details.

### ERP System

- `CUST_AZ12.csv` - Additional customer attributes.
- `LOC_A101.csv` - Customer location information.
- `PX_CAT_G1V2.csv` - Product category information.

The source files are organized under the `datasets/` directory.

## ELT Pipeline

### 1. Bronze Layer: Raw Data Ingestion

The Bronze layer serves as the initial landing area for data from the CRM and ERP systems.

**Implementation:**

- Created six tables to store source data.
- Used SQL Server `BULK INSERT` to ingest CSV files.
- Implemented stored procedures for loading data into the Bronze layer.
- Used batch-level and table-level execution time tracking.
- Included error handling through `TRY...CATCH` blocks.

**Main Scripts:**

- `scripts/bronze/Create ddl_bronze.sql`
- `scripts/bronze/proc_load_bronze.sql`

### 2. Silver Layer: Data Cleansing and Transformation

The Silver layer transforms raw Bronze data into standardized and consistent datasets.

**Key Transformations:**

- Removed unwanted whitespace using `TRIM()`.
- Handled duplicate customer records using `ROW_NUMBER()`.
- Standardized categorical values using `CASE` expressions.
- Handled missing and invalid values using conditional logic and `COALESCE()`.
- Standardized customer identifiers across source systems.
- Converted date fields into appropriate SQL date formats.
- Reconstructed product validity periods using the `LEAD()` window function.
- Validated and corrected sales amounts and pricing inconsistencies.

**Main Scripts:**

- `scripts/silver/ddl_silver.sql`
- `scripts/silver/proc_load_silver.sql`

### 3. Gold Layer: Analytical Data Modeling

The Gold layer presents the transformed data through analytical views organized into a Star Schema.

**Dimension Views:**

- `gold.dim_customers` - Customer attributes, demographics, and location.
- `gold.dim_products` - Product attributes, categories, subcategories, and costs.

**Fact View:**

- `gold.fact_sales` - Sales transactions containing order details, customer and product keys, quantities, and sales information.

**Key Implementation Details:**

- Created surrogate keys using `ROW_NUMBER()`.
- Integrated CRM and ERP attributes through relational joins.
- Connected fact records with customer and product dimensions.
- Filtered historical product records to retain current product information.
- Exposed the final analytical model through SQL views.

**Main Script:**

- `scripts/gold/ddl_gold.sql`

## Data Quality Assessment and Validation

Data quality checks are implemented across the Bronze, Silver, and Gold layers to identify inconsistencies and validate transformations.

| Script | Purpose |
|---|---|
| `01_bronze_data_quality_assessment.sql` | Identifies data quality issues in raw source data, including duplicate or NULL keys, unwanted spaces, inconsistent values, and invalid dates. |
| `02_silver_data_quality_validation.sql` | Validates data cleansing and standardization performed during the Bronze-to-Silver transformation. |
| `04_gold_layer_transformation_validation.sql` | Validates surrogate key uniqueness, referential integrity, and relationships within the Gold analytical model. |

These checks help identify data quality issues and assess whether the transformed datasets meet the requirements of the subsequent processing layer.

## Repository Structure

```text
01_data_warehouse/
│
├── datasets/
│   ├── source_crm/
│   │   ├── cust_info.csv
│   │   ├── prd_info.csv
│   │   └── sales_details.csv
│   │
│   └── source_erp/
│       ├── CUST_AZ12.csv
│       ├── LOC_A101.csv
│       └── PX_CAT_G1V2.csv
│
├── docs/
│   ├── data_architecture.png
│   ├── data_flow_diagram.png
│   ├── data_integration.png
│   └── data_model.png
│
├── scripts/
│   ├── bronze/
│   ├── silver/
│   ├── gold/
│   └── init_database.sql
│
└── tests/
    ├── 01_bronze_data_quality_assessment.sql
    ├── 02_silver_data_quality_validation.sql
    └── 04_gold_layer_transformation_validation.sql
```

## Technologies Used

- **Microsoft SQL Server** - Database development and data warehouse implementation.
- **T-SQL** - Data ingestion, transformation, validation, and analytical data modelling.
- **SQL Server Management Studio (SSMS)** - Database development and query execution.
- **Git & GitHub** - Version control and project documentation.

## Execution Workflow

To reproduce the data warehouse implementation:

1. Execute `scripts/init_database.sql` to create the database and Bronze, Silver, and Gold schemas.
2. Execute the Bronze DDL script to create the raw data tables.
3. Execute the Bronze loading procedure script.
4. Execute `bronze.load_bronze` to ingest the source CSV files.
5. Run the Bronze data quality assessment script.
6. Execute the Silver DDL and loading procedure scripts.
7. Execute `silver.load_silver` to cleanse and transform the data.
8. Run the Silver data quality validation script.
9. Execute the Gold DDL script to create the analytical views.
10. Run the Gold layer transformation validation script.

**Important:** Before executing the loading procedures, update the hardcoded CSV file paths in the `BULK INSERT` statements to match your local dataset directory. Ensure that the SQL Server service account has permission to access those files.

## Learning Reference

This project was developed as part of my hands-on SQL Data Warehouse learning journey, using the SQL Data Warehouse project tutorials by **Data with Baraa** as a learning reference.

The repository has been organized and extended with separate data quality assessment and validation scripts to document the checks performed across the Medallion layers.
````
