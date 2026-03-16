# Warehouse ER Diagram — Architecture Overview

End-to-end flow from the MySQL source database (`northwind`) through the ETL scripts into the data warehouse (`northwind_dw`) and up to the analytics layer.

```mermaid
flowchart TD

    subgraph SOURCE["Source Database — northwind"]
        direction TB
        S1[(customers)]
        S2[(orders)]
        S3[("order details")]
        S4[(products)]
        S5[(categories)]
        S6[(suppliers)]
        S7[(employees)]
        S8[(shippers)]
    end

    subgraph ETL["ETL Scripts — warehouse_sql/"]
        direction TB
        E1["load_dimensions.sql\n(creates dim tables)"]
        E2["load_fact_shipments.sql\n(creates fact table)"]
    end

    subgraph DW["Data Warehouse — northwind_dw"]
        direction TB
        D1[(dim_customer)]
        D2[(dim_product)]
        D3[(dim_employee)]
        D4[(dim_shipper)]
        D5[(fact_shipments)]
    end

    subgraph ANALYTICS["Analytics Layer — analytics/"]
        direction TB
        A1["analytical_queries.sql\n(Key Metrics · Q1–Q5)"]
    end

    S1 -->|"CustomerID, CompanyName,\nCity, Country"| E1
    S4 -->|"ProductID, ProductName"| E1
    S5 -->|"CategoryName"| E1
    S6 -->|"CompanyName"| E1
    S7 -->|"EmployeeID, Name, Title"| E1
    S8 -->|"ShipperID, CompanyName"| E1

    S2 -->|"OrderID, OrderDate,\nCustomerID, EmployeeID,\nShipVia"| E2
    S3 -->|"OrderID, ProductID,\nQuantity, UnitPrice,\nDiscount"| E2

    E1 --> D1
    E1 --> D2
    E1 --> D3
    E1 --> D4
    E2 --> D5

    D1 --> A1
    D2 --> A1
    D3 --> A1
    D4 --> A1
    D5 --> A1
```
