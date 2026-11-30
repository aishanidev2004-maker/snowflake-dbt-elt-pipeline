# dbt project

Run these commands from this directory after configuring `~/.dbt/profiles.yml`:

```bash
dbt debug
dbt run
dbt test
dbt docs generate
```

The project expects `DE_DEMO.RAW.ORDERS_INCREMENTAL` to exist and contain data.
