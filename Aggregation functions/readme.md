# 📊 E-Commerce Sales Analytics in MySQL: Aggregate, String & JSON Functions

Welcome to the official code repository for our YouTube tutorial on **MySQL Aggregate Functions**! In this project, we set up an `ecommerce_analytics` database, import a real-world retail sales CSV dataset, and write analytical queries ranging from basic summary statistics to advanced JSON data aggregation.

📺 **Watch the Full Video Tutorial:** [Insert Your YouTube Video Link Here]

---

## 🎯 What You Will Learn

This script walks through three core areas of SQL data analysis in MySQL 8.0+:

1. **Database Setup & Bulk CSV Importing**
   - Creating a structured schema (`sales_data_sample`).
   - Using `LOAD DATA LOCAL INFILE` with `STR_TO_DATE`, `COALESCE`, and `NULLIF` to clean messy date formats and empty strings during import.
2. **Standard Numeric Aggregate Functions**
   - `COUNT()` & `COUNT(DISTINCT)` — Total records, unique orders, and unique customer counts.
   - `SUM()` & Conditional Aggregation (`CASE WHEN`) — Total revenue vs. shipped order revenue.
   - `AVG()` with Subqueries — Calculating true Average Order Value (AOV) across grouped order numbers.
   - `MIN()` & `MAX()` with `GROUP BY` — Finding lowest and highest transaction amounts and quantities across product lines.
3. **String & JSON Aggregate Functions**
   - `GROUP_CONCAT()` — Creating comma-separated lists of distinct product codes per product line.
   - `JSON_ARRAYAGG()` — Aggregating product codes and customer order numbers into JSON arrays.
   - `JSON_OBJECTAGG()` — Mapping product codes to their MSRP values as structured key-value JSON objects.

---

## 🛠️ Prerequisites

- **MySQL Server 8.0+** (Required for `JSON_ARRAYAGG` and `JSON_OBJECTAGG`)
- **MySQL Workbench** or any SQL client
- **Dataset:** `sales_data_sample.csv` *(Download link: [Insert Dataset Link or mention repo `/data` folder])*

---

## 🚀 How to Run This Project

### Step 1: Prepare the CSV File
1. Download `sales_data_sample.csv`.
2. Move it to your MySQL Uploads directory (default on Windows):
   ```text
   C:\ProgramData\MySQL\MySQL Server 8.0\Uploads\sales_data_sample.csv
