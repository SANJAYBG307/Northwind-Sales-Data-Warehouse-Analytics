# Data Dictionary for Northwind Data Warehouse

# This document explains the meaning of each table and column in the warehouse

## fact_sales

# Stores measurable sales events at the order-line level

sales_id - Unique identifier for each sales fact record
order_id - Identifier of the order from the source system
order_date - Date when the order was placed in the source system
product_key - Surrogate key linking to the product dimension
customer_key - Surrogate key linking to the customer dimension
employee_key - Surrogate key linking to the employee dimension
shipper_key - Surrogate key linking to the shipper dimension
quantity - Number of product units ordered
unit_price - Price of a single product unit
discount - Discount applied to the order line
revenue - Calculated revenue after applying discount

## dim_customer

# Contains descriptive information about customers

customer_key - Surrogate key used by the warehouse
customer_id - Original customer identifier from the source system
company_name - Name of the customer company
city - City where the customer is located
country - Country where the customer is located

## dim_product

# Contains descriptive information about products

product_key - Surrogate key used by the warehouse
product_id - Original product identifier from the source system
product_name - Name of the product
category - Product category name
supplier - Supplier company name

## dim_employee

# Contains descriptive information about sales employees

employee_key - Surrogate key used by the warehouse
employee_id - Original employee identifier from the source system
employee_name - Full name of the employee
title - Job title of the employee

## dim_shipper

# Contains descriptive information about shipping companies

shipper_key - Surrogate key used by the warehouse
shipper_id - Original shipper identifier from the source system
company_name - Name of the shipping company