# Star Schema Design for Northwind Data Warehouse

# This document describes the dimensional model used in the data warehouse

## Fact Table

# fact_sales stores measurable business events related to product sales
# Each record represents a single product sold within an order

fact_sales
- sales_id
- order_id
- product_key
- customer_key
- employee_key
- shipper_key
- order_date
- quantity
- unit_price
- discount
- revenue

## Dimension Tables

# dim_customer stores information about customers who place orders

dim_customer
- customer_key
- customer_id
- company_name
- city
- country

# dim_product stores product information

dim_product
- product_key
- product_id
- product_name
- category
- supplier

# dim_employee stores sales employee information

dim_employee
- employee_key
- employee_id
- employee_name
- title

# dim_shipper stores shipping company information

dim_shipper
- shipper_key
- shipper_id
- company_name