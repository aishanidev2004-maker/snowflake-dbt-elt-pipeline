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

