# Snowflake and dbt ELT Pipeline

## Overview

This project focuses on an ELT data workflow using Snowflake and dbt. It covers the process of loading raw data, organizing it into structured models, and transforming it into a format suitable for analytical queries.

## Technologies Used
- Snowflake
- SQL
- dbt
- Python

## Workflow

**1. Data Setup**
- Create the Snowflake database, schema, warehouse and required tables.
- Prepare sample order data for processing.
- Organize raw data within the source schema.

**2. Data Transformation**
- Define source tables in dbt.
- Create staging models to standardize raw order data.
- Build fact models for structured analytical data.

**3. Data Validation**
- Perform SQL-based data validation.
- Add dbt tests for model quality.
- Maintain model and source documentation.

## Project Structure

```text
snowflake-dbt-elt-pipeline/
├── snowflake/
│   ├── 01_setup.sql
│   ├── 02_sample_data.sql
│   └── 03_validation.sql
├── dbt_project/
│   ├── models/
│   │   ├── staging/
│   │   └── marts/
│   ├── dbt_project.yml
│   └── profiles.yml.example
├── README.md
└── .gitignore
```

## Key Concepts
- ELT workflow
- Snowflake data warehousing
- SQL transformations
- dbt staging and fact models
- Data validation and testing
- Source definitions and documentation

- # Databricks Medallion Data Pipeline

## Overview

This project demonstrates a data processing pipeline using the Medallion Architecture in Databricks. Using PySpark and Delta Lake, the pipeline processes order data through Bronze, Silver, and Gold layers, with each layer performing a specific stage of data processing.

## Technologies Used
- Databricks
- Python
- PySpark
- Delta Lake
- JSON

## Pipeline Architecture

**1. Bronze Layer – Data Ingestion**
- Read raw order records from JSON files.
- Add ingestion timestamps and source-file details.
- Store the ingested data in Delta format.

**2. Silver Layer – Data Transformation**
- Convert columns into appropriate data types.
- Standardize order status values.
- Filter invalid records.
- Remove duplicate order IDs.

**3. Gold Layer – Data Aggregation**
- Group order data by date and status.
- Calculate order counts.
- Calculate total and average order amounts.
- Prepare aggregated data for analytical use.

## Project Structure

```text
databricks-medallion-data-pipeline/
├── data/
│   └── orders_sample.json
├── src/
│   ├── 01_bronze_ingestion.py
│   ├── 02_silver_transformation.py
│   └── 03_gold_aggregation.py
├── docs/
│   └── architecture.md
├── README.md
└── .gitignore
```

## Key Concepts
- Medallion Architecture
- Batch data ingestion
- PySpark data transformations
- Delta Lake storage
- Data cleaning and validation
- Aggregation and analytical data processing
