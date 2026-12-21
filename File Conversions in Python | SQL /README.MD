# File Conversions in Python | SQL to CSV | Parquet to CSV

![Python](https://img.shields.io/badge/Python-3.x-blue?logo=python&logoColor=white)
![Pandas](https://img.shields.io/badge/Pandas-Data_Processing-150458?logo=pandas&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-Database-4479A1?logo=mysql&logoColor=white)
![SQLAlchemy](https://img.shields.io/badge/SQLAlchemy-Database_Connectivity-red)
![PyArrow](https://img.shields.io/badge/PyArrow-Parquet-orange)
![CSV](https://img.shields.io/badge/File_Format-CSV-green)
![Parquet](https://img.shields.io/badge/File_Format-Parquet-blue)
![Status](https://img.shields.io/badge/Status-Active-success)

## Project Overview

This repository demonstrates practical file conversion techniques using Python for Data Analytics and Data Engineering workflows.

File conversion is the process of transforming data from one file format into another to improve application compatibility, data sharing, storage efficiency, reporting, and integration between different systems.

This project covers two important file conversion techniques using Python, Pandas, MySQL, SQLAlchemy, and PyArrow.

1. **SQL Query Result to CSV Conversion:** Retrieve SQL query results from a MySQL database using Python and export the results into CSV format.
2. **Parquet File to CSV Conversion:** Read an existing Parquet file using Python and convert the data into CSV format.

The project uses retail sales and e-commerce datasets to demonstrate real-world business applications.

## Objectives

- Understand file conversion and its importance in Data Analytics.
- Understand different file formats such as CSV and Parquet.
- Establish MySQL database connectivity using Python.
- Execute SQL queries using SQLAlchemy.
- Retrieve SQL query results into Pandas DataFrames.
- Export SQL query results into CSV files.
- Generate and read Parquet files using PyArrow.
- Convert Parquet files into CSV format.
- Understand the business applications of automated file conversions.
- Explore Python-based automation for reporting and data pipelines.

## Technologies & Libraries

| Technology | Purpose |
|---|---|
| Python | Programming and automation |
| Pandas | Data manipulation and file conversion |
| MySQL | Relational database management |
| SQLAlchemy | Database connectivity |
| MySQL Connector Python | MySQL database driver |
| PyArrow | Parquet file processing |
| CSV | Data exchange and reporting format |
| Apache Parquet | Column-oriented analytical storage |

## Project Structure

```text
File-Conversions-in-Python/
│
├── SQL_to_CSV/
│   ├── retail_sales_database.sql
│   ├── sql_to_csv_conversion.py
│   └── completed_sales_report.csv
│
├── Parquet_to_CSV/
│   ├── parquet_to_csv_conversion.py
│   ├── sales_data_archive.parquet
│   └── converted_from_parquet.csv
│
├── Sample_Datasets/
│   ├── customer_orders_sample.parquet
│   └── customer_orders_converted.csv
│
├── requirements.txt
│
└── README.md
```

## 1. What is File Conversion?

File conversion refers to transforming data from one file format into another without unnecessarily losing the underlying information.

Examples include:

- SQL Query Result to CSV
- Parquet to CSV
- Excel to CSV
- CSV to JSON
- JSON to CSV
- CSV to Parquet

### Why is File Conversion Required?

- Application compatibility
- Data sharing between departments
- Business reporting and analytics
- Data integration
- Storage optimization
- ETL pipeline development
- Automated reporting workflows

## 2. File Conversion Techniques Covered

### A. SQL Query Result to CSV Conversion Using Python

**Business Scenario: Retail Sales Reporting**

A retail organization maintains customer transaction information in a MySQL database.

The management team requires a report containing completed sales transactions, including transaction details, product categories, regions, and calculated revenue.

Instead of manually exporting query results from MySQL Workbench, Python is used to automate the SQL-to-CSV conversion process.

**Dataset: Retail Sales Transactions**

Database Name: `retail_analytics`

Table Name: `sales_transactions`

Columns:

| Column | Description |
|---|---|
| transaction_id | Unique transaction identifier |
| order_date | Transaction date |
| customer_id | Customer identifier |
| region | Sales region |
| product_category | Product category |
| units_sold | Quantity purchased |
| unit_price_inr | Unit selling price in INR |
| payment_status | Transaction payment status |

**SQL Database Creation and Sample Data**

```sql
CREATE DATABASE IF NOT EXISTS retail_analytics;

USE retail_analytics;

CREATE TABLE sales_transactions (
    transaction_id INT PRIMARY KEY,
    order_date DATE,
    customer_id VARCHAR(10),
    region VARCHAR(20),
    product_category VARCHAR(30),
    units_sold INT,
    unit_price_inr DECIMAL(10, 2),
    payment_status VARCHAR(15)
);

INSERT INTO sales_transactions VALUES
(1001, '2026-11-01', 'CUST-101', 'South', 'Electronics', 2, 24500.00, 'Completed'),
(1002, '2026-11-01', 'CUST-102', 'North', 'Home Appliances', 1, 18999.50, 'Completed'),
(1003, '2026-11-02', 'CUST-103', 'West', 'Apparel', 5, 1499.00, 'Completed'),
(1004, '2026-11-02', 'CUST-104', 'South', 'Electronics', 1, 52000.00, 'Pending'),
(1005, '2026-11-03', 'CUST-105', 'East', 'Groceries', 12, 450.75, 'Completed'),
(1006, '2026-11-03', 'CUST-106', 'North', 'Electronics', 3, 12500.00, 'Completed'),
(1007, '2026-11-04', 'CUST-107', 'West', 'Home Appliances', 1, 34000.00, 'Refunded'),
(1008, '2026-11-04', 'CUST-108', 'South', 'Apparel', 4, 2200.00, 'Completed'),
(1009, '2026-11-05', 'CUST-109', 'East', 'Electronics', 1, 68900.00, 'Completed'),
(1010, '2026-11-05', 'CUST-110', 'North', 'Groceries', 8, 820.00, 'Completed');

SELECT * FROM sales_transactions;
```

**SQL Query for Completed Sales Report**

```sql
SELECT
    transaction_id,
    order_date,
    region,
    product_category,
    (units_sold * unit_price_inr) AS total_revenue_inr
FROM sales_transactions
WHERE payment_status = 'Completed';
```

**Python Implementation: SQL Query Result to CSV**

```python
import pandas as pd
from sqlalchemy import create_engine

# Establish MySQL database connection
db_connection_str = (
    'mysql+mysqlconnector://root:your_password@localhost:3306/retail_analytics'
)

db_engine = create_engine(db_connection_str)

# Define SQL query
query = """
SELECT
    transaction_id,
    order_date,
    region,
    product_category,
    (units_sold * unit_price_inr) AS total_revenue_inr
FROM sales_transactions
WHERE payment_status = 'Completed';
"""

# Retrieve SQL query results into DataFrame
df_sql = pd.read_sql(query, con=db_engine)

# Export DataFrame into CSV
df_sql.to_csv(
    'completed_sales_report.csv',
    index=False,
    encoding='utf-8'
)

print("SQL query results successfully exported to CSV")
```

**Expected Output:**

`completed_sales_report.csv`

The generated CSV file contains only completed sales transactions with calculated revenue.

### B. Parquet File to CSV Conversion Using Python

**Business Scenario: E-commerce Data Archiving**

An e-commerce organization maintains historical customer order information in Parquet format to support analytical workloads and efficient storage.

However, business users require CSV files for reporting, Excel analysis, and sharing information with other departments.

Python and Pandas can be used to read the Parquet file and convert it into CSV format.

**Step 1: Generate a Parquet File from SQL Results**

```python
import pandas as pd

# Generate Parquet file from existing SQL DataFrame
df_sql.to_parquet(
    'sales_data_archive.parquet',
    engine='pyarrow',
    index=False
)

print("Parquet file successfully generated")
```

**Step 2: Convert Parquet File into CSV**

```python
import pandas as pd

# Read Parquet file
df_parquet = pd.read_parquet(
    'sales_data_archive.parquet',
    engine='pyarrow'
)

# Export Parquet data into CSV
df_parquet.to_csv(
    'converted_from_parquet.csv',
    index=False,
    encoding='utf-8'
)

print("Parquet file successfully converted to CSV")
```

**Expected Output:**

- Input: `sales_data_archive.parquet`
- Output: `converted_from_parquet.csv`

The generated CSV file contains the same dataset retrieved from the original SQL query.

## 3. Additional Practical Project: Generate 50 Rows of E-commerce Data

This project also demonstrates generating a sample e-commerce dataset using Python without requiring an existing SQL database.

**Dataset Name:** Customer Orders Sample

**Number of Records:** 50

**Business Domain:** E-commerce and Retail Analytics

**Dataset Columns:**

| Column | Description |
|---|---|
| order_id | Unique order identifier |
| order_date | Order date |
| customer_id | Customer identifier |
| region | Geographical sales region |
| product_category | Product category |
| units_sold | Quantity purchased |
| unit_price_inr | Unit price in INR |
| total_amount_inr | Total order amount |
| payment_mode | Payment method |
| is_express_delivery | Express delivery indicator |
| order_status | Order fulfillment status |

**Python Implementation: Generate Sample Dataset**

```python
import pandas as pd
import random
from datetime import datetime, timedelta

# Ensure reproducible random data
random.seed(42)

regions = ['South', 'North', 'West', 'East']

categories = [
    'Electronics',
    'Home Appliances',
    'Apparel',
    'Groceries',
    'Footwear'
]

payment_modes = [
    'UPI',
    'Credit Card',
    'Net Banking',
    'Debit Card'
]

statuses = [
    'Delivered',
    'Shipped',
    'Processing',
    'Returned'
]

base_date = datetime(2026, 11, 1)

records = []

# Generate 50 sample records
for i in range(1, 51):

    units = random.randint(1, 10)

    unit_price = round(
        random.uniform(350.0, 45000.0), 2
    )

    records.append({
        'order_id': f'ORD-{1000 + i}',
        'order_date': (
            base_date + timedelta(
                days=random.randint(0, 22)
            )
        ).strftime('%Y-%m-%d'),

        'customer_id': f'CUST-{random.randint(200, 299)}',
        'region': random.choice(regions),
        'product_category': random.choice(categories),
        'units_sold': units,
        'unit_price_inr': unit_price,
        'total_amount_inr': round(units * unit_price, 2),
        'payment_mode': random.choice(payment_modes),
        'is_express_delivery': random.choice([True, False]),
        'order_status': random.choice(statuses)
    })

# Create Pandas DataFrame
df_sample = pd.DataFrame(records)

# Convert order_date into datetime format
df_sample['order_date'] = pd.to_datetime(
    df_sample['order_date']
)

# Save DataFrame into Parquet
parquet_file = 'customer_orders_sample.parquet'

df_sample.to_parquet(
    parquet_file,
    engine='pyarrow',
    index=False
)

print(f"Parquet file created with {len(df_sample)} rows.")
```

**Python Implementation: Parquet to CSV Conversion**

```python
# Read generated Parquet file
df_from_parquet = pd.read_parquet(
    parquet_file,
    engine='pyarrow'
)

# Inspect preserved data types
print(df_from_parquet.dtypes)

# Convert Parquet into CSV
csv_file = 'customer_orders_converted.csv'

df_from_parquet.to_csv(
    csv_file,
    index=False,
    encoding='utf-8-sig'
)

print("Parquet to CSV conversion completed successfully.")
```

**Expected Deliverables:**

- `customer_orders_sample.parquet`
- `customer_orders_converted.csv`

## 4. Difference Between CSV and Parquet

| Aspect | CSV | Parquet |
|---|---|---|
| Full Form | Comma-Separated Values | Apache Parquet |
| Structure | Row-oriented text format | Column-oriented binary format |
| Readability | Human-readable | Requires compatible software |
| Data Types | No formal schema | Preserves schema and data types |
| Compression | Generally larger | Supports efficient compression |
| Analytical Performance | Can be slower for column-based queries | Optimized for analytical column reads |
| Applications | Excel, reporting, data exchange | Data lakes, big data, analytical pipelines |
| Common Tools | Excel, Pandas, Power BI | PyArrow, Spark, Pandas, Databricks |

## 5. Business Applications

### Banking and Financial Services
- Store historical transaction information in Parquet.
- Generate daily reconciliation reports in CSV.
- Support financial analysis and fraud detection.

### E-commerce and Retail
- Store customer orders and clickstream data in Parquet.
- Generate daily sales and inventory reports in CSV.
- Share product performance reports with business teams.

### Healthcare and Insurance
- Store historical claims information in Parquet.
- Generate approved claims reports in CSV.
- Support analytical processing and external data exchange.

### Logistics and Supply Chain
- Store historical vehicle tracking and delivery data in Parquet.
- Generate route performance and delivery reports in CSV.
- Share operational information with regional teams.

## 6. Manual Export vs Python Automation

| Aspect | Manual MySQL Workbench Export | Python Automation |
|---|---|---|
| Execution | Manual | Automated |
| Recurring Reports | Requires repeated manual effort | Can be scheduled |
| Data Processing | Limited to manual workflow | Supports preprocessing |
| Integration | Requires additional steps | Supports application integrations |
| Reusability | Repeated manual operations | Reusable scripts |
| Scalability | Less convenient for large workflows | Supports chunked processing |

**Business Use Cases for Python Automation:**

1. Scheduled daily and monthly MIS reporting.
2. Automated sales and revenue reporting.
3. Data masking and preprocessing.
4. Integration with SharePoint, AWS S3, and Power BI workflows.
5. Repeatable and auditable data export processes.

## 7. Installation and Prerequisites

**Prerequisites:**

- Python 3.x
- MySQL Server
- MySQL Workbench
- Jupyter Notebook or VS Code
- Basic knowledge of SQL and Python

**Install Required Libraries:**

```bash
pip install pandas sqlalchemy mysql-connector-python pyarrow
```

## 8. Important Python Functions Covered

| Function | Purpose |
|---|---|
| `create_engine()` | Establish database engine |
| `pd.read_sql()` | Execute SQL queries and retrieve results |
| `pd.DataFrame()` | Create structured datasets |
| `to_csv()` | Export DataFrame into CSV |
| `pd.read_parquet()` | Read Parquet files |
| `to_parquet()` | Export DataFrame into Parquet |
| `pd.to_datetime()` | Convert values into datetime format |
| `dtypes` | Inspect DataFrame data types |

## 9. Learning Outcomes

After completing this project, you will understand how to:

- Connect Python with MySQL databases.
- Execute SQL queries from Python.
- Convert SQL query results into CSV files.
- Generate Parquet files using Pandas and PyArrow.
- Convert Parquet files into CSV format.
- Generate sample business datasets using Python.
- Understand CSV and Parquet storage differences.
- Apply file conversion techniques in business analytics workflows.
- Build a foundation for automated ETL and reporting pipelines.

## 10. Business-Oriented Project Deliverables

| Project | Output File |
|---|---|
| Retail SQL Sales Export | `completed_sales_report.csv` |
| SQL Results Parquet Archive | `sales_data_archive.parquet` |
| Converted Parquet Sales Report | `converted_from_parquet.csv` |
| E-commerce Sample Dataset | `customer_orders_sample.parquet` |
| Converted E-commerce Dataset | `customer_orders_converted.csv` |

## 11. Future Enhancements

- Automate daily SQL-to-CSV exports using Windows Task Scheduler.
- Implement chunk-based processing for large SQL datasets.
- Add data validation and row-count checks.
- Implement exception handling and logging.
- Introduce CSV-to-Parquet conversion.
- Integrate generated files with Power BI.
- Automate file uploads to SharePoint and cloud storage.
- Build end-to-end ETL workflows using Python.

## Conclusion

This repository demonstrates how Python can simplify file conversion workflows in Data Analytics and Data Engineering.

By combining SQL, Pandas, SQLAlchemy, and PyArrow, we can retrieve, process, convert, and export business datasets into different file formats.

These techniques are useful for automated reporting, data integration, business intelligence, and enterprise data pipeline development.

**Learning Focus:** Python | SQL | Pandas | MySQL | CSV | Apache Parquet | Data Analytics | Data Engineering

---




**Repository Category:** Python for Data Analytics

**Project Type:** Practical Tutorial and Business Use Cases




```

6. ### 3. Definitions, Business Value & Project Deliverables

| **Aspect** | **CSV (Comma-Separated Values)** | **Parquet (Apache Parquet)** |
| --- | --- | --- |
| **Definition** | A plain-text, row-oriented file format where each line represents a record and columns are separated by commas. | A binary, column-oriented open-source data storage format designed for high-performance analytics. |
| **Why It Is Used** | Universal compatibility; human-readable; opens natively in Excel, Notepad, and almost every legacy or modern software tool. | Extreme compression (saves 70%–80% storage); preserves strict data types (dates, floats, integers); lightning-fast column reads. |
| **Businesses Helped** | SMEs, finance teams, HR, vendor operations, and client-facing reporting teams that rely on spreadsheets and manual audits. | E-commerce, banking, healthcare, telecom, and logistics enterprises handling millions/billions of rows in data lakes. |
| **What You Can Deliver in Projects** | Automated daily MIS reports, vendor payout sheets, client-ready summary extracts, and Power BI/Excel ingestion feeds. | Optimized cloud data lake storage (AWS S3, Azure Data Lake, Snowflake staging), fast ETL pipelines, and historical data archives. |

### 4. Common Business Scenarios for These Formats

- **Banking & Financial Services:** Storing multi-year transaction logs in **Parquet** within cloud data lakes for compliance and fraud analytics, while converting daily reconciliation summaries into **CSV** for accounting teams and regulatory portals.
- **E-Commerce & Retail:** Capturing millions of clickstream and order events in **Parquet** for warehouse analytics, and exporting daily inventory stock-out alerts as **CSV** files for warehouse managers and suppliers.
- **Healthcare & Insurance:** Archiving historical claims data in **Parquet** to reduce cloud storage costs, while generating **CSV** extracts of approved claims for third-party hospital billing systems.
- **Logistics & Supply Chain:** Aggregating IoT fleet GPS pings in **Parquet**, and delivering **CSV** route-performance reports to regional fleet coordinators.

### 5. MySQL Workbench Manual Download vs. Automated Python Script

While MySQL Workbench allows you to click **Export -> CSV** directly from the result grid, relying on manual downloads breaks down at scale. Python-driven SQL-to-CSV automation is implemented in the following business scenarios:

1. **Scheduled & Unattended Reporting:** When leadership requires a sales or operations CSV in a shared folder or email inbox every morning at 7:00 AM before analysts log in.
2. **Large Data Volumes (Memory & Timeout Limits):** MySQL Workbench frequently freezes or crashes when exporting result sets exceeding 500,000 to 1 million rows. Python streams data in chunks cleanly without UI overhead.
3. **Multi-Step Pre-Processing:** When raw SQL outputs need data masking (e.g., hiding customer phone numbers), currency formatting, or combining data from two different databases before generating the final CSV.
4. **Downstream Pipeline Integration:** When the generated CSV must immediately be uploaded to an SFTP server, AWS S3 bucket, SharePoint folder, or triggered into a Power Automate / Power BI refresh workflow.
5. **Auditability & Zero Human Error:** Eliminates the risk of an analyst accidentally forgetting a `WHERE` filter, selecting the wrong delimiter, or overwriting yesterday's manual export.

**How It Works & Benefits the Business:**
A Python script acts as a headless bridge: it authenticates with the database, executes the exact version-controlled SQL query, validates row counts, formats the output, and drops the CSV into a target directory via a scheduler (Windows Task Scheduler, cron, or Airflow). This reduces manual reporting hours to zero, guarantees 100% data consistency, and accelerates decision-making.
