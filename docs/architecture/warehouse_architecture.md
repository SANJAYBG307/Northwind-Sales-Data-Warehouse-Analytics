# Warehouse Architecture

## Layout

The repository is organized by purpose so source data, SQL, documentation, and visual assets stay separated.

* `data/source/` stores the raw Northwind source dump
* `sql/exploration/` contains source profiling and discovery queries
* `sql/etl/` contains warehouse load scripts
* `sql/analytics/` contains KPI and business analysis queries
* `docs/requirements/` contains business requirements
* `docs/modeling/` contains dimensional model documentation and the data dictionary
* `docs/assets/diagrams/` contains exported diagram images

## Data Flow

1. Source data is loaded into MySQL as the operational Northwind database.
2. Exploration queries inspect the source structure and confirm key tables.
3. ETL scripts create and populate the warehouse schema in `northwind_dw`.
4. Analytical queries read from the warehouse fact and dimension tables.

## Design Notes

* The source database uses the table name `order details`, so queries against it must use backticks in MySQL.
* The warehouse scripts are designed to keep the source and warehouse schemas separate.
* The main analytical fact table is `fact_sales`.
