-- This script creates and loads the fact_shipments table for the data warehouse
-- The fact table stores shipment and sales metrics derived from orders and order_details

USE northwind_dw; -- Ensure the fact table is created in the warehouse database

DROP TABLE IF EXISTS fact_shipments;
CREATE TABLE fact_shipments (shipment_id INT AUTO_INCREMENT PRIMARY KEY, order_id INT, order_date DATE, product_key INT, customer_key INT, employee_key INT, shipper_key INT, quantity INT, unit_price DECIMAL(10,2), discount DECIMAL(4,2), revenue DECIMAL(12,2)); -- Create the central fact table storing shipment metrics and foreign keys

INSERT INTO fact_shipments (order_id, order_date, product_key, customer_key, employee_key, shipper_key, quantity, unit_price, discount, revenue)
SELECT
o.OrderID, -- Extract the order identifier from the orders table
o.OrderDate, -- Store the order date in the warehouse for time-based analysis
dp.product_key, -- Map the product to its surrogate key in the product dimension
dc.customer_key, -- Map the customer to its surrogate key in the customer dimension
de.employee_key, -- Map the employee to its surrogate key in the employee dimension
ds.shipper_key, -- Map the shipper to its surrogate key in the shipper dimension
od.Quantity, -- Extract the quantity of the product ordered
od.UnitPrice, -- Extract the unit price of the product
od.Discount, -- Extract the discount applied to the order line
(od.Quantity * od.UnitPrice * (1 - od.Discount)) -- Calculate the revenue metric after applying discount
FROM northwind.orders o -- Source table containing order information
JOIN northwind.`order details` od ON o.OrderID = od.OrderID -- Join order details to get product level line items
JOIN dim_product dp ON od.ProductID = dp.product_id -- Map source product id to product dimension key
JOIN dim_customer dc ON o.CustomerID = dc.customer_id -- Map source customer id to customer dimension key
JOIN dim_employee de ON o.EmployeeID = de.employee_id -- Map source employee id to employee dimension key
JOIN dim_shipper ds ON o.ShipVia = ds.shipper_id; -- Map shipping company to shipper dimension key