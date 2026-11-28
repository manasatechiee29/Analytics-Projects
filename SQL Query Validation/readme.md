# 📊 SQL Query Validation & Data Quality Audit (`hr_validation_db`)

A comprehensive end-to-end **SQL Query Validation and Data Quality Framework** built in **MySQL 8.0**. This project demonstrates how to ingest a normalized 6-table relational HR dataset, enforce referential integrity, prevent silent join fan-out errors, and execute automated reconciliation test cases.

---

## 📑 Table of Contents
1. [Project Overview](#-project-overview)
2. [Repository Structure](#-repository-structure)
3. [Database Schema & Entity Summary](#-database-schema--entity-summary)
4. [Critical Validation Watchout: Join Fan-Out](#-critical-validation-watchout-join-fan-out)
5. [Setup & Data Ingestion Guide](#-setup--data-ingestion-guide)
6. [SQL Validation Test Suite](#-sql-validation-test-suite)
7. [Data Dictionary & Validation Rules](#-data-dictionary--validation-rules)

---

## 🎯 Project Overview
In data analytics and ETL pipelines, passing syntax checks does not guarantee accurate business metrics. This repository validates a **300,024-employee relational HR database** across five core data quality dimensions:
* **Row Count Reconciliation:** Verifying exact source-to-target record counts across all 6 tables.
* **Uniqueness & Duplicate Audits:** Ensuring primary and composite keys contain zero duplicate entries.
* **Null & Mandatory Field Checks:** Auditing critical attributes for `NULL` or whitespace-only values.
* **Metric & Financial Reconciliation:** Detecting and preventing multi-billion-dollar payroll inflation caused by improper many-to-many joins.
* **Data Type, Domain & Logic Validation:** Enforcing regex patterns, categorical constraints, salary bounds, and minimum legal working age logic (`>= 18` years at hire).

---

## 📁 Repository Structure
```text
├── data/
│   ├── departments.csv                 # Master lookup of organizational departments (9 rows)
│   ├── titles.csv                      # Master lookup of corporate job titles (7 rows)
│   ├── employees.csv                   # Core employee demographic dimension (300,024 rows)
│   ├── salaries.csv                    # Annual base compensation fact table (300,024 rows)
│   ├── dept_emp.csv                    # Many-to-many employee-department bridge (331,603 rows)
│   └── dept_manager.csv                # Department leadership bridge table (24 rows)
├── docs/
│   ├── HR Dataset Data Dictionary.pdf  # Detailed schema specs, cardinality map, & rules
│   ├── hr_dataset_data_dictionary.xlsx # Excel reference workbook
│   └── MySQL Dataset Import Commands.pdf # CLI LOAD DATA LOCAL INFILE cheat sheet
├── sql/
│   └── SQL Query Validation commands.sql # DDL schema creation & 5-stage validation suite
└── README.md                           # Project documentation
```

---

## 🗄️ Database Schema & Entity Summary

The database (`hr_validation_db`) models employee demographics, titles, departmental assignments, leadership history, and compensation across six normalized tables:

| Table Name | Source File | Expected Rows | Primary Key | Granularity & Role |
| :--- | :--- | :---: | :--- | :--- |
| **`departments`** | `departments.csv` | `9` | `dept_no` | Master lookup of organizational departments. |
| **`titles`** | `titles.csv` | `7` | `title_id` | Master lookup of standardized corporate job titles. |
| **`employees`** | `employees.csv` | `300,024` | `emp_no` | Core employee dimension (1 row per unique employee). |
| **`salaries`** | `salaries.csv` | `300,024` | `emp_no` | Compensation fact table (1:1 mapping with `employees`). |
| **`dept_emp`** | `dept_emp.csv` | `331,603` | `(emp_no, dept_no)` | Many-to-many bridge linking employees to departments (includes transfers). |
| **`dept_manager`** | `dept_manager.csv` | `24` | `(dept_no, emp_no)` | Bridge table mapping department managers across departments. |

### Relationship & Cardinality Map
* **`titles` (7) $\rightarrow$ `employees` (300,024):** `1:Many` via `title_id = emp_title_id` *(Safe lookup join)*
* **`employees` (300,024) $\rightarrow$ `salaries` (300,024):** `1:1` via `emp_no = emp_no` *(Safe 1:1 join; preserves payroll sum)*
* **`employees` (300,024) $\rightarrow$ `dept_emp` (331,603):** `1:Many` via `emp_no = emp_no` *(⚠️ **Fan-out risk:** +31,579 extra rows)*
* **`departments` (9) $\rightarrow$ `dept_emp` (331,603):** `1:Many` via `dept_no = dept_no` *(Lookup join for department names)*
* **`departments` (9) $\rightarrow$ `dept_manager` (24):** `1:Many` via `dept_no = dept_no` *(2 to 4 historical managers per department)*
* **`employees` (300,024) $\rightarrow$ `dept_manager` (24):** `1:0..1` via `emp_no = emp_no` *(Subset of 24 leadership records)*

---

## ⚠️ Critical Validation Watchout: Join Fan-Out

Understanding table granularity is essential before writing analytical `JOIN` queries:
* While **`employees`** and **`salaries`** each contain **300,024** unique records, **`dept_emp`** contains **331,603** records because **31,579 employees** held assignments in two different departments.
* **The Impact:** Joining `salaries` directly to `dept_emp` without pre-aggregation or deduplication duplicates employee salaries across departments, **inflating total company payroll by `$1,677,267,792` (~$1.68B)**:
  * **True Total Payroll:** `$15,892,491,033.00`
  * **Inflated Payroll (Unvalidated Join):** `$17,569,758,825.00`

---

## 🚀 Setup & Data Ingestion Guide

### 1. Create Database & Tables
Run the DDL section of `sql/SQL Query Validation commands.sql` in **MySQL Workbench** or via CLI to initialize `hr_validation_db` and create all tables with primary keys, foreign keys, and `ENUM` constraints.

### 2. Connect to MySQL CLI with `local_infile` Enabled
Place the 6 CSV files in your MySQL `Uploads` directory (e.g., `C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/`) and connect via Command Prompt:
```bash
"C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe" --local-infile=1 -u root -p
```
Select the database:
```sql
USE hr_validation_db;
```

### 3. Load Data in Dependency Order
> **Note:** Parent lookup tables (`departments` and `titles`) must be loaded first to satisfy Foreign Key constraints. Raw dates in `employees.csv` (`M/D/YYYY`) are parsed inline using `STR_TO_DATE`.

```sql
-- Step 1: Load Lookup Tables
LOAD DATA LOCAL INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/departments.csv'
INTO TABLE departments FIELDS TERMINATED BY ',' ENCLOSED BY '"' LINES TERMINATED BY '\n' IGNORE 1 ROWS;

LOAD DATA LOCAL INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/titles.csv'
INTO TABLE titles FIELDS TERMINATED BY ',' ENCLOSED BY '"' LINES TERMINATED BY '\n' IGNORE 1 ROWS;

-- Step 2: Load Employees with Inline Date Transformation
LOAD DATA LOCAL INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/employees.csv'
INTO TABLE employees
FIELDS TERMINATED BY ',' ENCLOSED BY '"' LINES TERMINATED BY '\n' IGNORE 1 ROWS
(emp_no, emp_title_id, @birth_date_str, first_name, last_name, sex, @hire_date_str)
SET
    birth_date = STR_TO_DATE(@birth_date_str, '%c/%e/%Y'),
    hire_date  = STR_TO_DATE(@hire_date_str, '%c/%e/%Y');

-- Step 3: Load Fact & Bridge Tables
LOAD DATA LOCAL INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/salaries.csv'
INTO TABLE salaries FIELDS TERMINATED BY ',' ENCLOSED BY '"' LINES TERMINATED BY '\n' IGNORE 1 ROWS;

LOAD DATA LOCAL INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/dept_emp.csv'
INTO TABLE dept_emp FIELDS TERMINATED BY ',' ENCLOSED BY '"' LINES TERMINATED BY '\n' IGNORE 1 ROWS;

LOAD DATA LOCAL INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/dept_manager.csv'
INTO TABLE dept_manager FIELDS TERMINATED BY ',' ENCLOSED BY '"' LINES TERMINATED BY '\n' IGNORE 1 ROWS;
```

---

## 🧪 SQL Validation Test Suite

All validation queries are located in `sql/SQL Query Validation commands.sql` and are organized into 5 automated audit checks:

| Check # | Validation Category | Test Objective & Pass Criteria |
| :---: | :--- | :--- |
| **1** | **Row Count Reconciliation** | Compares `COUNT(*)` across all 6 tables against expected baseline counts (`9`, `7`, `300,024`, `300,024`, `331,603`, `24`). |
| **2** | **Duplicate Record Check** | Uses `GROUP BY ... HAVING COUNT(*) > 1` on `employees(emp_no)`, `salaries(emp_no)`, and `dept_emp(emp_no, dept_no)`. **Pass:** `0` rows returned. |
| **3** | **Null & Mandatory Field Audit** | Evaluates `IS NULL` and `TRIM(col) = ''` across `emp_no`, `emp_title_id`, `first_name`, `last_name`, and `salary`. **Pass:** All sums equal `0`. |
| **4** | **Metric & Payroll Reconciliation** | Reconciles `SUM(salary)` (`$15,892,491,033.00`) against reporting joins (`variance = 0.00`) and isolates the `+$1.68B` fan-out variance when joining `dept_emp`. |
| **5** | **Data Type, Bounds & Domain Rules** | Validates salary range (`$0 < salary <= $500,000`), date chronology (`hire_date <= CURRENT_DATE()`, `age_at_hire >= 18`), `sex IN ('M','F')`, and title ID regex `^[a-z][0-9]{4}$`. **Pass:** `0` anomalies returned. |

---

## 📖 Data Dictionary & Validation Rules

### 1. `departments`
* **`dept_no`** (`CHAR(4)`, PK, `NOT NULL`): Unique department code matching regex `^d[0-9]{3}$` (e.g., `d001`, `d009`).
* **`dept_name`** (`VARCHAR(40)`, `UNIQUE`, `NOT NULL`): Official department name (e.g., `Marketing`, `Finance`).

### 2. `titles`
* **`title_id`** (`CHAR(5)`, PK, `NOT NULL`): Unique title identifier matching regex `^[a-z][0-9]{4}$` (e.g., `s0001`, `e0003`).
* **`title`** (`VARCHAR(50)`, `UNIQUE`, `NOT NULL`): Standardized job title label (e.g., `Staff`, `Senior Engineer`).

### 3. `employees`
* **`emp_no`** (`INT`, PK, `NOT NULL`): Unique employee ID (`10001` – `499999`).
* **`emp_title_id`** (`CHAR(5)`, FK $\rightarrow$ `titles.title_id`, `NOT NULL`): Job title code; zero orphan keys permitted.
* **`birth_date`** (`DATE`, `NOT NULL`): Employee birth date (`YYYY-MM-DD`).
* **`first_name`** (`VARCHAR(50)`, `NOT NULL`): Given name; non-null and non-blank.
* **`last_name`** (`VARCHAR(50)`, `NOT NULL`): Family name; non-null and non-blank.
* **`sex`** (`ENUM('M', 'F')`, `NOT NULL`): Restricted strictly to `'M'` or `'F'`.
* **`hire_date`** (`DATE`, `NOT NULL`): Hire date; must be $\le$ `CURRENT_DATE()` and at least 18 years after `birth_date`.

### 4. `salaries`
* **`emp_no`** (`INT`, PK, FK $\rightarrow$ `employees.emp_no`): 1:1 mapping with `employees`.
* **`salary`** (`DECIMAL(12,2)`, `NOT NULL`): Annual base salary (observed range: `$40,000.00` – `$129,492.00`; total sum: `$15,892,491,033.00`).

### 5. `dept_emp`
* **`emp_no`** (`INT`, Composite PK, FK $\rightarrow$ `employees.emp_no`): Employee ID (appears up to 2 times for employees who transferred departments).
* **`dept_no`** (`CHAR(4)`, Composite PK, FK $\rightarrow$ `departments.dept_no`): Assigned department code.

### 6. `dept_manager`
* **`dept_no`** (`CHAR(4)`, Composite PK, FK $\rightarrow$ `departments.dept_no`): Managed department code (all 9 departments represented).
* **`emp_no`** (`INT`, Composite PK, FK $\rightarrow$ `employees.emp_no`): Employee ID of department manager.
