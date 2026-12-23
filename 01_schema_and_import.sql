-- ============================================================================
-- Project 5: Retail Sales Data Analysis
-- File: 01_schema_and_import.sql
-- Target RDBMS: MySQL 8.0+
-- ============================================================================

CREATE DATABASE IF NOT EXISTS retail_sales_db;
USE retail_sales_db;

DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS retail_sales_raw;

-- 1. Staging table matching retail_sales.csv columns
CREATE TABLE retail_sales_raw (
    order_id VARCHAR(20) PRIMARY KEY,
    order_date DATE NOT NULL,
    product VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10, 2) NOT NULL,
    sales_amount DECIMAL(12, 2) NOT NULL,
    customer VARCHAR(100) NOT NULL,
    region VARCHAR(50) NOT NULL
);

-- Option A: Import retail_sales.csv using MySQL Workbench Table Data Import Wizard
-- Option B: Import via LOAD DATA LOCAL INFILE (adjust path if needed)
-- LOAD DATA LOCAL INFILE 'E:/PROJECTS/05_Retail_Sales_Data_Analysis/retail_sales.csv'
-- INTO TABLE retail_sales_raw
-- FIELDS TERMINATED BY ',' ENCLOSED BY '"'
-- LINES TERMINATED BY '\r\n'
-- IGNORE 1 ROWS
-- (order_id, order_date, product, category, quantity, unit_price, sales_amount, customer, region);

-- 2. Normalized Dimension & Fact Tables (enables relational JOIN queries)
CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL UNIQUE,
    region VARCHAR(50) NOT NULL
);

CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL UNIQUE,
    category VARCHAR(50) NOT NULL,
    unit_price DECIMAL(10, 2) NOT NULL
);

CREATE TABLE orders (
    order_id VARCHAR(20) PRIMARY KEY,
    order_date DATE NOT NULL,
    customer_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    sales_amount DECIMAL(12, 2) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- 3. Populate normalized tables from retail_sales_raw after CSV import
INSERT INTO customers (customer_name, region)
SELECT DISTINCT customer, region
FROM retail_sales_raw;

INSERT INTO products (product_name, category, unit_price)
SELECT DISTINCT product, category, unit_price
FROM retail_sales_raw;

INSERT INTO orders (order_id, order_date, customer_id, product_id, quantity, sales_amount)
SELECT
    r.order_id,
    r.order_date,
    c.customer_id,
    p.product_id,
    r.quantity,
    r.sales_amount
FROM retail_sales_raw r
JOIN customers c ON r.customer = c.customer_name
JOIN products p ON r.product = p.product_name;
