-- This file explores the Northwind database structure
-- Select the database
USE northwind;
-- It helps analysts understand tables and sample data before building a data warehouse
SHOW TABLES; -- Query the database to display all table names available in the Northwind database
-- The next query inspects the orders table structure
DESCRIBE orders; -- Display column names and data types in the orders table
-- The next query inspects the `order details` table structure
DESCRIBE `order details`; -- Display column names and data types for order line items
-- The next query inspects the products table structure
DESCRIBE products; -- Display column names and data types for the products table
-- The next query counts how many orders exist in the system
SELECT COUNT(*) AS total_orders FROM orders; -- Count the number of rows in the orders table
-- The next query counts how many order line items exist
SELECT COUNT(*) AS total_order_lines FROM `order details`; -- Count rows in the `order details` table
-- The next query counts how many products exist
SELECT COUNT(*) AS total_products FROM products; -- Count rows in the products table
-- The next query previews a small sample of orders
SELECT * FROM orders LIMIT 5; -- Display the first five records from the orders table
-- The next query previews a small sample of order details
SELECT * FROM `order details` LIMIT 5; -- Display the first five records from the `order details` table
-- End of exploration queries for Stage 2