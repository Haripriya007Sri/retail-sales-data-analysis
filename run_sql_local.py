"""
Local SQL Runner & SQLite Database Builder for Project 5 (No MySQL Server Required).
Creates retail_sales.db and runs all 7 analytical queries so beginners can test SQL in VS Code immediately.
"""

import os
import sqlite3
import pandas as pd

BASE_DIR = os.path.dirname(os.path.abspath(__file__))
CSV_PATH = os.path.join(BASE_DIR, "retail_sales.csv")
DB_PATH = os.path.join(BASE_DIR, "retail_sales.db")


def build_sqlite_db():
    df = pd.read_csv(CSV_PATH)
    if os.path.exists(DB_PATH):
        os.remove(DB_PATH)
    con = sqlite3.connect(DB_PATH)

    df.to_sql("retail_sales_raw", con, index=False)
    con.execute("CREATE TABLE customers (customer_id INTEGER PRIMARY KEY AUTOINCREMENT, customer_name TEXT UNIQUE, region TEXT)")
    con.execute("CREATE TABLE products (product_id INTEGER PRIMARY KEY AUTOINCREMENT, product_name TEXT UNIQUE, category TEXT, unit_price REAL)")
    con.execute("""
        CREATE TABLE orders (
            order_id TEXT PRIMARY KEY,
            order_date TEXT,
            customer_id INTEGER,
            product_id INTEGER,
            quantity INTEGER,
            sales_amount REAL,
            FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
            FOREIGN KEY (product_id) REFERENCES products(product_id)
        )
    """)
    con.execute("INSERT INTO customers (customer_name, region) SELECT DISTINCT Customer, Region FROM retail_sales_raw")
    con.execute('INSERT INTO products (product_name, category, unit_price) SELECT DISTINCT Product, Category, "Unit Price" FROM retail_sales_raw')
    con.execute("""
        INSERT INTO orders (order_id, order_date, customer_id, product_id, quantity, sales_amount)
        SELECT r."Order ID", r."Order Date", c.customer_id, p.product_id, r.Quantity, r."Sales Amount"
        FROM retail_sales_raw r
        JOIN customers c ON r.Customer = c.customer_name
        JOIN products p ON r.Product = p.product_name
    """)
    con.commit()
    return con


def run_queries(con):
    queries = {
        "1. Overall KPIs": """
            SELECT COUNT(order_id) AS total_orders,
                   SUM(quantity) AS total_units_sold,
                   ROUND(SUM(sales_amount), 2) AS total_sales,
                   ROUND(AVG(sales_amount), 2) AS avg_order_value
            FROM orders
        """,
        "2. Top-Selling Products": """
            SELECT p.product_name, p.category,
                   SUM(o.quantity) AS total_units_sold,
                   COUNT(o.order_id) AS order_count,
                   ROUND(SUM(o.sales_amount), 2) AS total_sales
            FROM orders o
            JOIN products p ON o.product_id = p.product_id
            GROUP BY p.product_name, p.category
            ORDER BY total_sales DESC
        """,
        "3. Category-wise Sales": """
            SELECT p.category,
                   COUNT(o.order_id) AS total_orders,
                   SUM(o.quantity) AS total_units,
                   ROUND(SUM(o.sales_amount), 2) AS total_sales
            FROM orders o
            JOIN products p ON o.product_id = p.product_id
            GROUP BY p.category
            ORDER BY total_sales DESC
        """,
        "4. Region-wise Sales": """
            SELECT c.region,
                   COUNT(o.order_id) AS total_orders,
                   SUM(o.quantity) AS total_units,
                   ROUND(SUM(o.sales_amount), 2) AS total_sales
            FROM orders o
            JOIN customers c ON o.customer_id = c.customer_id
            GROUP BY c.region
            ORDER BY total_sales DESC
        """,
        "5. Monthly Sales Trend": """
            SELECT strftime('%Y-%m', o.order_date) AS sales_month,
                   COUNT(o.order_id) AS total_orders,
                   SUM(o.quantity) AS total_units,
                   ROUND(SUM(o.sales_amount), 2) AS monthly_sales
            FROM orders o
            GROUP BY sales_month
            ORDER BY sales_month ASC
        """,
        "6. Customer-wise Sales": """
            SELECT c.customer_name, c.region,
                   COUNT(o.order_id) AS total_orders,
                   ROUND(SUM(o.sales_amount), 2) AS total_sales
            FROM orders o
            JOIN customers c ON o.customer_id = c.customer_id
            GROUP BY c.customer_name, c.region
            ORDER BY total_sales DESC
        """,
    }

    for title, sql in queries.items():
        print(f"\n=== {title} ===")
        print(pd.read_sql_query(sql, con).to_string(index=False))


if __name__ == "__main__":
    conn = build_sqlite_db()
    print(f"Created SQLite database: {DB_PATH}")
    run_queries(conn)
    conn.close()
