-- This file explores the Northwind database structure before warehouse loading
USE northwind;

-- ============================================================
-- SCHEMA DISCOVERY
-- ============================================================

SHOW TABLES;

DESCRIBE orders;
DESCRIBE `order details`;
DESCRIBE products;
DESCRIBE customers;
DESCRIBE employees;
DESCRIBE shippers;
DESCRIBE suppliers;
DESCRIBE categories;

-- ============================================================
-- SOURCE VOLUME CHECKS
-- ============================================================

SELECT COUNT(*) AS total_orders FROM orders;
SELECT COUNT(*) AS total_order_lines FROM `order details`;
SELECT COUNT(*) AS total_products FROM products;
SELECT COUNT(*) AS total_customers FROM customers;
SELECT COUNT(*) AS total_employees FROM employees;
SELECT COUNT(*) AS total_shippers FROM shippers;
SELECT COUNT(*) AS total_suppliers FROM suppliers;
SELECT COUNT(*) AS total_categories FROM categories;

-- ============================================================
-- TIME COVERAGE
-- ============================================================

SELECT
	MIN(OrderDate) AS first_order_date,
	MAX(OrderDate) AS last_order_date,
	COUNT(DISTINCT YEAR(OrderDate)) AS active_years
FROM orders;

-- ============================================================
-- BUSINESS-CRITICAL SOURCE PREVIEWS
-- ============================================================

SELECT * FROM orders LIMIT 5;
SELECT * FROM `order details` LIMIT 5;
SELECT * FROM products LIMIT 5;
SELECT * FROM customers LIMIT 5;
SELECT * FROM employees LIMIT 5;
SELECT * FROM shippers LIMIT 5;
SELECT * FROM suppliers LIMIT 5;
SELECT * FROM categories LIMIT 5;

-- ============================================================
-- RELATIONSHIP AND QUALITY CHECKS
-- ============================================================

SELECT COUNT(*) AS orders_without_customer
FROM orders o
LEFT JOIN customers c ON o.CustomerID = c.CustomerID
WHERE c.CustomerID IS NULL;

SELECT COUNT(*) AS orders_without_employee
FROM orders o
LEFT JOIN employees e ON o.EmployeeID = e.EmployeeID
WHERE e.EmployeeID IS NULL;

SELECT COUNT(*) AS orders_without_shipper
FROM orders o
LEFT JOIN shippers s ON o.ShipVia = s.ShipperID
WHERE s.ShipperID IS NULL;

SELECT COUNT(*) AS order_lines_without_product
FROM `order details` od
LEFT JOIN products p ON od.ProductID = p.ProductID
WHERE p.ProductID IS NULL;

SELECT COUNT(*) AS products_without_category
FROM products p
LEFT JOIN categories c ON p.CategoryID = c.CategoryID
WHERE p.CategoryID IS NOT NULL AND c.CategoryID IS NULL;

SELECT COUNT(*) AS products_without_supplier
FROM products p
LEFT JOIN suppliers s ON p.SupplierID = s.SupplierID
WHERE p.SupplierID IS NOT NULL AND s.SupplierID IS NULL;

-- ============================================================
-- BUSINESS PROFILE CHECKS
-- ============================================================

SELECT
	c.Country,
	COUNT(*) AS total_customers
FROM customers c
GROUP BY c.Country
ORDER BY total_customers DESC, c.Country ASC;

SELECT
	c.CategoryName,
	COUNT(*) AS total_products
FROM products p
LEFT JOIN categories c ON p.CategoryID = c.CategoryID
GROUP BY c.CategoryName
ORDER BY total_products DESC, c.CategoryName ASC;

SELECT
	s.CompanyName AS shipper_name,
	COUNT(*) AS total_orders_handled
FROM orders o
JOIN shippers s ON o.ShipVia = s.ShipperID
GROUP BY s.ShipperID, s.CompanyName
ORDER BY total_orders_handled DESC;

-- End of exploration queries