Northwind Capstone Pipeline

1. Project Overview

This project is an end-to-end Enterprise Analytics Pipeline based on the Northwind Traders dataset.

The objective is to extract raw transactional data, load it into a staging database, transform it into a dimensional Data Warehouse, perform statistical analysis using Python, and create an interactive executive dashboard in Power BI.

2. Technologies Used

Python — Data extraction, ETL automation and statistical analysis

MySQL — Staging database and Data Warehouse

SQL — Data transformations, UPSERT operations and data validation

Pandas — Data cleaning and exploratory data analysis

SciPy and Statsmodels — Statistical hypothesis testing

Power BI — Interactive dashboards and business reporting

GitHub — Version control and project documentation

3. Project Architecture

The intended data flow is:

Northwind CSV Files → Python ETL → MySQL Staging (stg) → MySQL Data Warehouse (dw) → Python Statistical Analysis / Power BI Dashboard

The staging schema preserves the original source tables.

The warehouse schema uses a Star Schema architecture with a central sales fact table and supporting dimensions.

4. Repository Structure

northwind-capstone-pipeline/
├── data/
│   └── raw/
├── sql/
│   ├── 01_create_db_and_schemas.sql
│   ├── 02_create_staging.sql
│   ├── 03_create_warehouse.sql
│   ├── 04_upsert_dimensions.sql
│   └── 05_upsert_fact_sales.sql
├── src/
│   ├── __init__.py
│   ├── config.py
│   ├── db_connector.py
│   ├── stage_raw_data.py
│   └── transform_warehouse.py
├── notebooks/
│   └── statistical_analysis.ipynb
├── reports/
│   └── northwind_executive_dashboard.pbix
├── run_pipeline.py
├── requirements.txt
├── .gitignore
└── README.md

Note: This is the target repository structure. Some components are still being validated or completed.

5. Data Warehouse Design

The target warehouse uses a Star Schema with:

Fact table: fact_sales

Customer dimension

Product dimension

Date dimension

Additional dimensions as required by the source data

The warehouse is designed to support repeatable, idempotent data loading and analytical reporting.

6. ETL Pipeline

The intended ETL pipeline consists of:

Extracting the Northwind CSV source files.

Loading raw data into the staging schema.

Creating and populating warehouse dimensions.

Loading the sales fact table.

Validating data integrity and checking for duplicate records.

Verifying that repeated pipeline runs produce consistent results.

7. Statistical Analysis

Statistical analysis will be performed using Python, including exploratory data analysis, business hypothesis formulation, appropriate statistical tests, interpretation of p-values and confidence intervals, and actionable business recommendations.

Detailed findings will be added after the analysis is completed.

8. Power BI Dashboard

The executive dashboard will include:

Sales KPIs

Order and customer metrics

Sales trends

Product and customer analysis

Interactive slicers and filters

Dynamic measures and field parameters

9. Installation and Execution

Detailed installation, database configuration, and pipeline execution instructions will be added after the ETL pipeline has been validated.

10. Project Status

Work in progress. Database architecture, automated ingestion, statistical analysis, and dashboard deliverables are being verified against the capstone requirements.