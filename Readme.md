 🏦 Modern Bank Data Warehouse


 ![dbt graph](graph.png)

![dbt](https://img.shields.io/badge/dbt-Transformation-orange) ![SQL Server](https://img.shields.io/badge/SQL_Server-Storage-red) ![Python](https://img.shields.io/badge/Python-ETL-blue)

 Project Overview
This project demonstrates a modern ELT (Extract, Load, Transform) pipeline for a banking institution. It ingests raw, messy customer data from CSVs, cleans it using dbt (Data Build Tool), and enforces data quality standards with automated testing.

 Architecture
1.  Bronze Layer (Raw): Ingested raw CSV data (`seeds/raw_customers.csv`).
2.  Silver Layer (Staging): SQL transformations to remove duplicates and fix NULL values (`models/stg_customers.sql`).
3.  Gold Layer (Quality): Automated schema tests (`unique`, `not_null`) to ensure data reliability.

 Key Features
 Automated Cleaning: SQL logic automatically standardizes names (Title Case) and handles missing emails.
 Data Quality Testing: CI/CD pipeline fails if duplicate Customer IDs are detected.
 Lineage: Full traceability from raw data to final models.

 How to Run
1.  `dbt seed` - Loads the raw data.
2.  `dbt run` - Transforms the data.
3.  `dbt test` - Validates the data quality.