# Northwind Capstone Project: End-to-End Enterprise Analytics Pipeline

## Project Overview
This Capstone Project demonstrates the design and implementation of an end-to-end enterprise analytics pipeline using the classic Northwind Traders dataset. The goal is to transform raw OLTP transactional data into a dimensional Data Warehouse schema, apply statistical thinking to generate business insights, and deliver an executive-ready Power BI dashboard.

The pipeline includes:
- Automated Python ETL scripts to ingest 13 raw CSV files into a staging schema (`stg`).
- SQL transformation logic to populate a dimensional Star Schema (`dw`) with idempotent upsert/merge operations.
- A dedicated Date Dimension spanning from 1990-01-01 to 9999-12-31.
- Statistical analysis in Python (correlation, regression, ANOVA, Chi-Square) to evaluate pricing, promotional, and regional business patterns.
- An interactive Power BI dashboard connected to the `dw` schema, featuring KPIs, trend analysis, and dynamic filtering.

Deliverables:
- Complete GitHub repository with reproducible pipeline code and SQL scripts.
- Jupyter Notebook (`notebooks/statistical_analysis.ipynb`) with hypothesis testing and business recommendations.
- Power BI report (`reports/northwind_executive_dashboard.pbix`) providing executive-level insights.

---

## Repository Structure
northwind-capstone-pipeline/
│── .gitignore
│── README.md
│── requirements.txt
│── data/
│   └── raw/ (13 Raw CSV files)
│── sql/
│   ├── 01_create_db_and_schemas.sql
│   ├── 02_create_staging.sql
│   ├── 03_create_warehouse.sql
│   ├── 04_upsert_dimensions.sql
│   └── 05_upsert_fact_sales.sql
│── src/
│   ├── init.py
│   ├── config.py
│   ├── db_connector.py
│   ├── stage_raw_data.py
│   └── transform_warehouse.py
│── notebooks/
│   └── statistical_analysis.ipynb
│── reports/
│   └── northwind_executive_dashboard.pbix
│── run_pipeline.py

Code

---

## Setup Instructions
1. Clone the repository.  
2. Install dependencies:  
   ```bash
   pip install -r requirements.txt
Run database creation scripts (sql/01_create_db_and_schemas.sql).

Execute pipeline:

bash
python run_pipeline.py
Connect Power BI to the dw schema.

Database Architecture
Staging Schema (stg): Raw tables loaded 1:1 from CSV.

Warehouse Schema (dw): Star Schema with fact_sales and dimension tables (dim_customer, dim_product, dim_date).

Date Dimension: Generated from 1990-01-01 to 9999-12-31 with attributes (year, quarter, month, week, day, fiscal periods).

Phase 3 – Statistical Analysis
## Phase 3 – Statistical Analysis

This phase applied statistical techniques (Correlation, Regression, ANOVA, Chi-Square) to evaluate pricing and regional sales patterns. Results show significant positive correlation between discounts and sales, regression confirmed discount impact, ANOVA revealed differences in sales by country, and Chi-Square indicated category-specific discount usage.

Based on these findings, the business should adopt targeted discount campaigns, region-specific marketing strategies, and category-specific promotions to maximize sales performance.

Step 5: Interpretation
“ANOVA results show statistically significant differences in average sales across countries.”
ANOVA test → F-statistic = 4.48, p-value = 0.0115

Քանի որ p-value < 0.05 → Null Hypothesis մերժվում է։

Եզրակացություն → Sales–ը տարբեր է ըստ Country։

Step 6: Business Recommendations
Region-specific marketing campaigns (օր․ USA–ում targeted promotions, Germany–ում discount strategy)։

Pricing differentiation ըստ տարածաշրջանի։

Resource allocation → ավելի շատ ներդրումներ այն երկրներում, որտեղ sales–ը բարձր է։

Phase 4 – Power BI Dashboard
Direct connectivity to dw schema (DirectQuery/Import).

Proper 1-to-Many relationships between dimensions and fact tables.

Calculated columns and explicit DAX measures.

Multi-page dashboard with KPIs, trend analysis, dynamic filters, and parameter toggles.

Final Deliverables
GitHub Repository: Complete, executable codebase with reproducible pipeline.

Notebook: Statistical analysis with hypotheses, tests, outputs, and recommendations.

Power BI Report: Executive-ready dashboard connected to the dw schema.
