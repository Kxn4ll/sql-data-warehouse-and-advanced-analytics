# SQL Data Warehouse & Advanced Analytics

An end-to-end SQL Server project covering data warehousing, exploratory data analysis, and advanced business analytics.

The project demonstrates how raw data from CRM and ERP systems can be transformed into a structured data warehouse and used to generate meaningful business insights through SQL.

## Project Overview

This repository is organized into three interconnected projects:

| Project | Description |
|---|---|
| [01. Data Warehouse](01_data_warehouse/README.md) | Builds an end-to-end data warehouse using the Medallion Architecture, implementing Bronze, Silver, and Gold layers. Includes data ingestion, transformation, data modelling, and quality validation. |
| [02. Exploratory Data Analysis](02_exploratory_data_analysis/README.md) | Explores the data warehouse to understand business dimensions, date ranges, key metrics, data distributions, and performance rankings. |
| [03. Advanced Analytics](03_advanced_analytics/README.md) | Applies advanced SQL techniques to analyze trends, cumulative performance, year-over-year changes, contribution analysis, and customer and product segmentation. |

## Architecture

The data warehouse follows a three-layer Medallion Architecture:

- **Bronze Layer:** Stores raw data ingested from CRM and ERP source systems.
- **Silver Layer:** Cleans, standardizes, and transforms the raw data.
- **Gold Layer:** Contains business-ready analytical views organized into a Star Schema.

### Data Architecture

![Data Architecture](01_data_warehouse/docs/data_architecture.png)

### Data Flow

![Data Flow Diagram](01_data_warehouse/docs/data_flow_diagram.png)

### Data Integration

![Data Integration](01_data_warehouse/docs/data_integration.png)

### Data Model

![Data Model](01_data_warehouse/docs/data_model.png)

## Key Features

- **Data Integration:** Combines six source files from CRM and ERP systems.
- **ETL/ELT Processing:** Implements stored procedures for loading and transforming data across warehouse layers.
- **Data Quality:** Performs data quality assessments and validation across Bronze, Silver, and Gold layers.
- **Data Modelling:** Builds a Star Schema with customer and product dimensions and a sales fact table.
- **Exploratory Analysis:** Examines business metrics, dimensions, distributions, and rankings.
- **Advanced Analytics:** Performs trend analysis, cumulative analysis, performance comparisons, and segmentation.
- **Analytical Reporting:** Creates reusable customer and product reporting views.

## Technologies Used

- **Microsoft SQL Server:** Database management and query execution.
- **T-SQL:** Data ingestion, transformation, validation, and analytical queries.
- **SQL Server Management Studio (SSMS):** Database development and execution.
- **Git & GitHub:** Version control and project documentation.

## Repository Structure

```text
sql-data-warehouse-and-advanced-analytics/
│
├── 01_data_warehouse/
│   ├── datasets/
│   ├── docs/
│   ├── scripts/
│   ├── tests/
│   └── README.md
│
├── 02_exploratory_data_analysis/
│   ├── scripts/
│   └── README.md
│
├── 03_advanced_analytics/
│   ├── scripts/
│   └── README.md
│
├── LICENSE
└── README.md
```

## Getting Started

The projects are designed to be completed sequentially:

1. **Build the Data Warehouse:** Follow the instructions in [01_data_warehouse](01_data_warehouse/README.md) to create and populate the database.
2. **Perform Exploratory Analysis:** Execute the scripts in [02_exploratory_data_analysis](02_exploratory_data_analysis/README.md) to explore the Gold Layer.
3. **Perform Advanced Analytics:** Execute the scripts in [03_advanced_analytics](03_advanced_analytics/README.md) to perform deeper business analysis and generate analytical reports.

**Prerequisite:** Microsoft SQL Server and SQL Server Management Studio (SSMS).

## License

This project is licensed under the terms specified in the [LICENSE](LICENSE) file.
````
