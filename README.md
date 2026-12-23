# Project 5: Retail Sales Data Analysis

## Project Overview
A relational **SQL & Microsoft Excel Retail Sales Data Analysis** project. It models 120 retail orders across 12 products, 4 categories, 12 customers, and 4 regions in MySQL, executes analytical SQL queries, and presents an interactive Excel dashboard.

## Objective
To transform raw retail transaction data into a normalized relational database, answer key business questions with SQL (`JOIN`, `GROUP BY`, `WHERE`, `ORDER BY`, aggregates), and visualize performance in Excel.

## Problem Statement
Raw order spreadsheets make it difficult to answer multi-dimensional questions (e.g., top customers by region, monthly sales trends, and category revenue share) without manual pivoting. Normalizing the data in SQL and connecting it to a formula-driven Excel dashboard automates these insights.

## Technologies Used
- **MySQL 8.0+** — Relational schema (`customers`, `products`, `orders`), CSV import, and analytical queries
- **Microsoft Excel** — Formula-driven dashboard (`SUM`, `COUNTIF`, `SUMIF`, `COUNTA`, `TEXT`), AutoFilters, Freeze Panes, Column & Pie charts
- **CSV Dataset** — `retail_sales.csv` (120 rows)

## Folder Structure
```text
05_Retail_Sales_Data_Analysis/
├── retail_sales.csv                        # 120 retail order records (H2 2026)
├── 01_schema_and_import.sql                # MySQL database, staging & normalized schema
├── 02_retail_sales_analysis.sql            # 7 analytical SQL queries (JOIN, GROUP BY, aggregates)
├── Retail_Sales_Analysis_Dashboard.xlsx    # Excel dashboard with KPIs, tables & charts
├── User_Guide.md                           # Step-by-step MySQL + Excel instructions
└── README.md                               # Project documentation
```

## Features and Functionalities
- **Normalized MySQL Schema (`01_schema_and_import.sql`)**: Separates `retail_sales_raw` into `customers`, `products`, and `orders` with foreign keys.
- **SQL Analytics (`02_retail_sales_analysis.sql`)**:
  - Overall KPIs (Total Sales, Total Orders, Total Units, Avg Order Value)
  - Top-Selling Products, Category-wise Sales, Region-wise Sales
  - Monthly Sales Trend (`2026-07` to `2026-12`), Customer-wise Sales, and Filtered High-Value Orders
- **Excel Dashboard (`Retail_Sales_Analysis_Dashboard.xlsx`)**:
  - KPI Cards + Category, Region, Monthly, and Product summary tables
  - Monthly Sales Trend Column Chart and Category-wise Sales Share Pie Chart

## Dataset Information
- **Records**: 120 orders (`ORD-1001` to `ORD-1120`) from `2026-07-01` to `2026-12-20`
- **Columns**: `Order ID`, `Order Date`, `Product`, `Category`, `Quantity`, `Unit Price`, `Sales Amount`, `Customer`, `Region`

## Installation & Execution Instructions
1. Open **MySQL Workbench** and run `01_schema_and_import.sql` (import `retail_sales.csv` into `retail_sales_raw` before running the `INSERT` statements).
2. Run `02_retail_sales_analysis.sql` to view all 7 query outputs.
3. Open `Retail_Sales_Analysis_Dashboard.xlsx` in Microsoft Excel and click **Enable Editing**.

## Testing Results (Actual Verified Aggregations)
Verified relational schema and all analytical queries on `retail_sales.csv`:
- **Total Orders**: `120` | **Total Units Sold**: `476` | **Total Sales**: `\$98,439.50` | **Avg Order Value**: `\$820.33`
- **Top 3 Products**: `Standing Desk` (`\$28,060.00`), `Laptop Pro 15` (`\$27,600.00`), `27-inch 4K Monitor` (`\$11,400.00`)
- **Category-wise Sales**: `Electronics` (`\$49,785.00`), `Furniture` (`\$37,590.00`), `Accessories` (`\$9,804.50`), `Office Supplies` (`\$1,260.00`)
- **Region-wise Sales**: `West` (`\$34,480.00`), `South` (`\$27,406.00`), `East` (`\$23,216.50`), `North` (`\$13,337.00`)
- **Top 3 Customers**: `Delta Logistics` (`\$15,732.00`), `BlueSky Retail` (`\$12,866.00`), `Crestline Traders` (`\$11,583.00`)
- **Excel Workbook**: Verified 12 internal XML entries with forward-slash OPC paths and 0 XML errors.

## Screenshots
Open `Retail_Sales_Analysis_Dashboard.xlsx` in Excel and MySQL Workbench query results to capture portfolio screenshots.

## Project Outcome
Delivered a complete SQL + Excel retail analytics project with normalized relational tables, 7 business queries, and an executive Excel dashboard.

## Known Limitations
- SQL queries were verified in-memory via SQLite relational equivalents because MySQL Server is not pre-installed in this sandbox; MySQL-specific syntax (`AUTO_INCREMENT`, `DATE_FORMAT`) is included in the `.sql` scripts for MySQL 8.0+.
