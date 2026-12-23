-- ============================================================================
-- Project 5: Retail Sales Data Analysis
-- File: 02_retail_sales_analysis.sql
-- Target RDBMS: MySQL 8.0+
-- Demonstrates: SELECT, WHERE, GROUP BY, ORDER BY, JOIN, Aggregate Functions
-- ============================================================================

USE retail_sales_db;

-- 1. Overall KPIs: Total Sales, Total Orders, Total Units, Average Order Value
SELECT
    COUNT(order_id) AS total_orders,
    SUM(quantity) AS total_units_sold,
    ROUND(SUM(sales_amount), 2) AS total_sales,
    ROUND(AVG(sales_amount), 2) AS avg_order_value
FROM orders;

-- 2. Top-Selling Products (JOIN + GROUP BY + ORDER BY)
SELECT
    p.product_name,
    p.category,
    SUM(o.quantity) AS total_units_sold,
    COUNT(o.order_id) AS order_count,
    ROUND(SUM(o.sales_amount), 2) AS total_sales
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.product_name, p.category
ORDER BY total_sales DESC;

-- 3. Category-wise Sales Performance
SELECT
    p.category,
    COUNT(o.order_id) AS total_orders,
    SUM(o.quantity) AS total_units,
    ROUND(SUM(o.sales_amount), 2) AS total_sales,
    ROUND(AVG(o.sales_amount), 2) AS avg_order_value
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.category
ORDER BY total_sales DESC;

-- 4. Region-wise Sales Performance
SELECT
    c.region,
    COUNT(o.order_id) AS total_orders,
    SUM(o.quantity) AS total_units,
    ROUND(SUM(o.sales_amount), 2) AS total_sales
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.region
ORDER BY total_sales DESC;

-- 5. Monthly Sales Trend (H2 2026)
SELECT
    DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
    COUNT(o.order_id) AS total_orders,
    SUM(o.quantity) AS total_units,
    ROUND(SUM(o.sales_amount), 2) AS monthly_sales
FROM orders o
WHERE o.order_date BETWEEN '2026-07-01' AND '2026-12-31'
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
ORDER BY sales_month ASC;

-- 6. Customer-wise Sales Ranking (Top Customers)
SELECT
    c.customer_name,
    c.region,
    COUNT(o.order_id) AS total_orders,
    SUM(o.quantity) AS total_units,
    ROUND(SUM(o.sales_amount), 2) AS total_sales
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.customer_name, c.region
ORDER BY total_sales DESC;

-- 7. Filtered Query Example: High-Value Electronics Orders (> $500)
SELECT
    o.order_id,
    o.order_date,
    c.customer_name,
    c.region,
    p.product_name,
    o.quantity,
    o.sales_amount
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON o.product_id = p.product_id
WHERE p.category = 'Electronics'
  AND o.sales_amount > 500
ORDER BY o.sales_amount DESC;
