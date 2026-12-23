# Step-by-Step User Guide — Retail Sales Data Analysis

## 1. Importing Data into MySQL
1. Open **MySQL Workbench** (or MySQL CLI) and connect to your local MySQL server.
2. Open and run `01_schema_and_import.sql` up to the staging table creation (`retail_sales_raw`).
3. Import `retail_sales.csv` into `retail_sales_raw` using **Table Data Import Wizard** (right-click `retail_sales_raw` > *Table Data Import Wizard*) or `LOAD DATA LOCAL INFILE`.
4. Run the `INSERT INTO customers`, `INSERT INTO products`, and `INSERT INTO orders` statements at the bottom of `01_schema_and_import.sql` to populate the normalized tables.

## 2. Running SQL Analysis Queries
1. Open `02_retail_sales_analysis.sql` in MySQL Workbench.
2. Run each query (or the full script) to inspect:
   - Total Sales, Total Orders, Total Units, Average Order Value
   - Top-Selling Products
   - Category-wise & Region-wise Sales
   - Monthly Sales Trend
   - Customer-wise Sales & High-Value Electronics Orders

## 3. Exploring the Excel Dashboard
1. Open `Retail_Sales_Analysis_Dashboard.xlsx` in Microsoft Excel and click **Enable Editing**.
2. Review the `Dashboard` tab for KPI cards, Category/Region/Monthly/Product summaries, and both charts.
3. Use `Sales_Data` header filters to slice individual orders.
