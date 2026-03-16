-- Analytical queries for the Northwind Data Warehouse
-- Based on business requirements: sales performance and shipment activity analysis
USE northwind_dw;

-- ============================================================
-- KEY METRICS OVERVIEW
-- ============================================================

-- Total number of orders placed
SELECT COUNT(DISTINCT order_id) AS total_orders
FROM fact_shipments;

-- Total quantity of products sold across all orders
SELECT SUM(quantity) AS total_quantity_sold
FROM fact_shipments;

-- Total revenue generated across all orders
SELECT ROUND(SUM(revenue), 2) AS total_revenue
FROM fact_shipments;

-- Average order value (revenue per unique order)
SELECT ROUND(SUM(revenue) / COUNT(DISTINCT order_id), 2) AS avg_order_value
FROM fact_shipments;

-- Total shipment count (number of order line items shipped)
SELECT COUNT(*) AS shipment_count
FROM fact_shipments;

-- ============================================================
-- BUSINESS QUESTION 1: Which products generate the highest revenue?
-- ============================================================
SELECT
    dp.product_name,
    dp.category,
    SUM(fs.quantity)          AS total_quantity_sold,
    ROUND(SUM(fs.revenue), 2) AS total_revenue
FROM fact_shipments fs
JOIN dim_product dp ON fs.product_key = dp.product_key
GROUP BY dp.product_key, dp.product_name, dp.category
ORDER BY total_revenue DESC;

-- ============================================================
-- BUSINESS QUESTION 2: Which customers place the most orders?
-- ============================================================
SELECT
    dc.company_name,
    dc.city,
    dc.country,
    COUNT(DISTINCT fs.order_id) AS total_orders,
    ROUND(SUM(fs.revenue), 2)   AS total_revenue
FROM fact_shipments fs
JOIN dim_customer dc ON fs.customer_key = dc.customer_key
GROUP BY dc.customer_key, dc.company_name, dc.city, dc.country
ORDER BY total_orders DESC;

-- ============================================================
-- BUSINESS QUESTION 3: Which employees generate the most sales?
-- ============================================================
SELECT
    de.employee_name,
    de.title,
    COUNT(DISTINCT fs.order_id) AS total_orders,
    ROUND(SUM(fs.revenue), 2)   AS total_revenue
FROM fact_shipments fs
JOIN dim_employee de ON fs.employee_key = de.employee_key
GROUP BY de.employee_key, de.employee_name, de.title
ORDER BY total_revenue DESC;

-- ============================================================
-- BUSINESS QUESTION 4: Which shipping companies handle the most shipments?
-- ============================================================
SELECT
    ds.company_name              AS shipper,
    COUNT(DISTINCT fs.order_id)  AS total_orders_handled,
    COUNT(*)                     AS total_shipment_lines,
    ROUND(SUM(fs.revenue), 2)    AS total_revenue_shipped
FROM fact_shipments fs
JOIN dim_shipper ds ON fs.shipper_key = ds.shipper_key
GROUP BY ds.shipper_key, ds.company_name
ORDER BY total_orders_handled DESC;

-- ============================================================
-- BUSINESS QUESTION 5: How do sales change over time?
-- ============================================================
SELECT
    YEAR(fs.order_date)           AS order_year,
    MONTH(fs.order_date)          AS order_month,
    COUNT(DISTINCT fs.order_id)   AS total_orders,
    ROUND(SUM(fs.revenue), 2)     AS monthly_revenue
FROM fact_shipments fs
GROUP BY YEAR(fs.order_date), MONTH(fs.order_date)
ORDER BY order_year ASC, order_month ASC;
