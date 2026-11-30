# Snowflake + dbt ELT Pipeline (Starter Project)

> This is a starter implementation/template. Run it in your own Snowflake and dbt environment, validate each step, and update this README with what you actually execute before presenting it as a completed project.

## Overview
A small ELT example showing how raw order data can be loaded into Snowflake, incrementally processed, and transformed into analytics models with dbt.

## Architecture
Source files → Snowflake stage / Snowpipe → RAW table → Stream + Task → dbt staging model → dbt mart

## Contents
- `snowflake/01_setup.sql` — database, schema, warehouse, file format, stage, raw table, pipe, stream, task.
- `snowflake/02_sample_data.sql` — optional sample rows for local testing.
- `snowflake/03_validation.sql` — basic row-count and object checks.
- `dbt_project/` — dbt project with source declaration, staging model, mart model, and schema tests.
- `dbt_project/profiles.yml.example` — example profile; copy to your local `~/.dbt/profiles.yml` and replace placeholders.

## Requirements
- Snowflake account with permissions to create the objects used below.
- Python and dbt Core with the `dbt-snowflake` adapter, or a dbt Cloud project.
- A Snowflake stage/file ingestion setup if testing Snowpipe end-to-end.

## Setup
1. Review `snowflake/01_setup.sql`. Change database, schema, warehouse, and role names if needed.
2. Run the SQL in a Snowflake worksheet using a role with the required privileges.
3. For a Snowpipe test, upload a CSV matching `orders.csv` to the stage path and configure the pipe notification integration appropriate for your cloud provider. The pipe in the template is intentionally a placeholder and may need cloud-specific notification settings.
4. For a simple first test without cloud storage, insert sample rows using `snowflake/02_sample_data.sql`.
5. Copy `dbt_project/profiles.yml.example` to `~/.dbt/profiles.yml` and replace the placeholders. Do not commit real credentials.
6. From `dbt_project/`, run:
   ```bash
   dbt debug
   dbt run
   dbt test
   dbt docs generate
   ```

## Data model
- `stg_orders`: cleans and standardizes raw order fields.
- `fct_orders`: one row per order, with order amount and status.

## Security
Never commit passwords, private keys, tokens, account identifiers, or populated credential files. Keep `profiles.yml` out of Git and use environment variables or a secrets manager.

## Before publishing
- Execute the SQL and dbt commands in your own environment.
- Replace this starter README with an accurate record of what you implemented and tested.
- Add screenshots only after removing account names, identifiers, customer data, and credentials.
