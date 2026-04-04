# 📊 Northwind Sales Data Warehouse & Analytics

## 🚀 Project Overview

This project transforms raw transactional data from the Northwind database into a structured, analytics-ready data warehouse using **dimensional modeling** and **SQL-based ETL pipelines**.

The goal is to enable efficient reporting, business insights, and data-driven decision-making.

---

## 🧱 Data Warehouse Design

* Implemented a **Star Schema** for optimized analytical querying:

  * **Fact Table:** `fact_sales`
  * **Dimension Tables:**

    * `dim_customer`
    * `dim_product`
    * `dim_employee`
    * `dim_shipper`

* Designed for:

  * Faster query performance
  * Scalability
  * Easy integration with BI tools

* Time-based analysis is derived from `order_date` in the fact table.

---

## 🔄 ETL Process

Developed SQL-based ETL pipelines to:

1. **Extract** data from transactional tables
2. **Transform** data by:

   * Cleaning inconsistencies
   * Handling missing/null values
   * Standardizing formats
3. **Load** data into fact and dimension tables

✔ Ensured data integrity and consistency across the warehouse

---

## 📈 Key Business Metrics

The warehouse enables calculation of critical KPIs for business analysis:

* 📊 **Total Orders** — Total number of orders placed
* 📦 **Total Quantity Sold** — Volume of products sold across all orders
* 💰 **Total Revenue** — Total sales revenue generated
* 🧾 **Average Order Value (AOV)** — Revenue per unique order
* 🚚 **Shipment Count** — Total number of order line items shipped

---

## 🔍 Analytical Insights

SQL analysis answers key business questions:

* 🏆 **Top-performing products** — Which products generate the highest revenue?
* 👥 **Customer analysis** — Which customers place the most orders?
* 👔 **Employee performance** — Which employees generate the most sales?
* 🚢 **Shipping efficiency** — Which shipping companies handle the most shipments?
* 📅 **Sales trends** — How do sales change over time (monthly and seasonal patterns)?

---

## 🛠️ Tech Stack

* **Database:** MySQL
* **Language:** SQL
* **Concepts:**

  * ETL (Extract, Transform, Load)
  * Data Warehousing
  * Star Schema
  * Dimensional Modeling

---

## 📂 Project Structure

```
northwind-data-warehouse/
├── data/
│   └── source/
│       └── northwindmysql.sql          # Source OLTP database dump
├── docs/
│   ├── architecture/
│   │   └── warehouse_architecture.md   # Warehouse layers and file organization
│   ├── assets/
│   │   └── diagrams/
│   │       ├── star_schema.png         # Visual star schema diagram
│   │       └── warehouse_architecture.png # Warehouse architecture diagram
│   ├── insights/
│   │   └── warehouse_insights.md       # KPI results and business findings
│   ├── modeling/
│   │   ├── data_dictionary.md          # Field definitions and data types
│   │   └── star_schema_design.md       # Dimensional model documentation
│   └── requirements/
│       └── business_requirements.md    # Business goals and metrics
├── sql/
│   ├── analytics/
│   │   └── analytical_queries.sql      # KPI and business question queries
│   ├── etl/
│   │   ├── load_dimensions.sql         # Dimension table creation and loading
│   │   └── load_fact_sales.sql         # Fact table creation and loading
│   └── exploration/
│       └── explore_source_database.sql # Source table exploration
└── README.md                            # This file
```

---

## 💡 Key Learnings

* Hands-on experience in designing **data warehouse architectures**
* Built efficient **ETL pipelines using SQL**
* Improved skills in **analytical querying and KPI generation**
* Gained understanding of **data modeling best practices**

---

## 🔮 Future Improvements

* Integrate with BI tools like Power BI or Tableau
* Automate ETL workflows using scheduling tools
* Add incremental data loading
* Optimize queries for large-scale datasets

---

## 📬 Contact

If you found this project useful or have feedback, feel free to connect!
