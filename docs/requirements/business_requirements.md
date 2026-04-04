# Northwind Business Requirements

## Business Problem

Northwind needs a single reporting layer that turns transactional sales data into reliable business insight. The current operational database is not designed for fast analysis across products, customers, employees, shipping companies, and time periods, so management needs a warehouse that can support consistent KPI reporting and trend analysis.

## Stakeholders

* Management, who need a high-level view of sales and shipment performance
* Sales teams, who need customer and product performance insight
* Operations teams, who need shipment and fulfillment visibility
* Analysts and BI users, who need a clean star schema for reporting and ad hoc analysis

## Business Context

Northwind is a trading company that sells food products to customers around the world. Customers place orders for products, employees manage customer relationships and sales activity, and shipping companies fulfill deliveries.

## Business Objective

The data warehouse should support analysis of sales performance and shipment activity. The main goal is to understand how products, customers, employees, and shipping companies affect revenue, order volume, and operational efficiency.

## Warehouse Scope

The warehouse will use a star schema centered on `fact_sales` with the following dimensions:

* `dim_customer`
* `dim_product`
* `dim_employee`
* `dim_shipper`

Time-based analysis is derived from `order_date` in the fact table.

## Business Questions

* Which products generate the highest revenue?
* Which customers place the most orders?
* Which employees generate the most sales?
* Which shipping companies handle the most shipments?
* How do sales change over time?

## KPIs

* Total Orders: total number of orders placed
* Total Quantity Sold: total number of product units sold
* Total Revenue: total sales revenue generated
* Average Order Value: average revenue per order
* Shipment Count: total number of shipped order line items

## Analytical Focus

The warehouse will prioritize product sales, customer activity, employee performance, shipment trends, and time-based sales analysis. These outputs should support reporting, KPI tracking, and future dashboard development.