-- This script creates and loads dimension tables for the Northwind data warehouse
-- It extracts data from the source tables and loads them into dimensional tables

CREATE DATABASE IF NOT EXISTS northwind_dw; -- Create a separate database for warehouse objects
USE northwind_dw; -- Ensure all dimension tables are created in the warehouse database

DROP TABLE IF EXISTS dim_customer;
CREATE TABLE dim_customer (customer_key INT AUTO_INCREMENT PRIMARY KEY, customer_id VARCHAR(10), company_name VARCHAR(100), city VARCHAR(50), country VARCHAR(50)); -- Create the customer dimension table with a surrogate key

INSERT INTO dim_customer (customer_id, company_name, city, country) SELECT CustomerID, CompanyName, City, Country FROM northwind.customers; -- Extract customer information from the source customers table and load it into the dimension table

DROP TABLE IF EXISTS dim_product;
CREATE TABLE dim_product (product_key INT AUTO_INCREMENT PRIMARY KEY, product_id INT, product_name VARCHAR(100), category VARCHAR(100), supplier VARCHAR(100)); -- Create the product dimension table

INSERT INTO dim_product (product_id, product_name, category, supplier)
SELECT p.ProductID, p.ProductName, c.CategoryName, s.CompanyName
FROM northwind.products p
JOIN northwind.categories c ON p.CategoryID = c.CategoryID
JOIN northwind.suppliers s ON p.SupplierID = s.SupplierID; -- Extract product data and enrich it with category and supplier information

DROP TABLE IF EXISTS dim_employee;
CREATE TABLE dim_employee (employee_key INT AUTO_INCREMENT PRIMARY KEY, employee_id INT, employee_name VARCHAR(100), title VARCHAR(100)); -- Create the employee dimension table

INSERT INTO dim_employee (employee_id, employee_name, title)
SELECT EmployeeID, CONCAT(FirstName,' ',LastName), Title FROM northwind.employees; -- Extract employee names and job titles from the employees table

DROP TABLE IF EXISTS dim_shipper;
CREATE TABLE dim_shipper (shipper_key INT AUTO_INCREMENT PRIMARY KEY, shipper_id INT, company_name VARCHAR(100)); -- Create the shipper dimension table

INSERT INTO dim_shipper (shipper_id, company_name)
SELECT ShipperID, CompanyName FROM northwind.shippers; -- Extract shipping company data and load it into the dimension table