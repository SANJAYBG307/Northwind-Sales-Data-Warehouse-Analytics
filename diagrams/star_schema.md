# Star Schema Diagram — Northwind Data Warehouse

The fact table `fact_shipments` sits at the centre. Each dimension table connects to it via a surrogate key.

```mermaid
erDiagram

    fact_shipments {
        INT shipment_id PK
        INT order_id
        DATE order_date
        INT product_key FK
        INT customer_key FK
        INT employee_key FK
        INT shipper_key FK
        INT quantity
        DECIMAL unit_price
        DECIMAL discount
        DECIMAL revenue
    }

    dim_product {
        INT product_key PK
        INT product_id
        VARCHAR product_name
        VARCHAR category
        VARCHAR supplier
    }

    dim_customer {
        INT customer_key PK
        VARCHAR customer_id
        VARCHAR company_name
        VARCHAR city
        VARCHAR country
    }

    dim_employee {
        INT employee_key PK
        INT employee_id
        VARCHAR employee_name
        VARCHAR title
    }

    dim_shipper {
        INT shipper_key PK
        INT shipper_id
        VARCHAR company_name
    }

    fact_shipments }o--|| dim_product   : "product_key"
    fact_shipments }o--|| dim_customer  : "customer_key"
    fact_shipments }o--|| dim_employee  : "employee_key"
    fact_shipments }o--|| dim_shipper   : "shipper_key"
```
