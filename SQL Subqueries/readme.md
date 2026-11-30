# SQL Subqueries – Retail Customer & Sales Analytics

![SQL](https://img.shields.io/badge/Language-SQL-blue)
![Database](https://img.shields.io/badge/Database-MySQL_8.0-orange)
![Platform](https://img.shields.io/badge/Platform-MySQL_Workbench-blue)
![Domain](https://img.shields.io/badge/Domain-Retail_Analytics-green)
![Status](https://img.shields.io/badge/Status-Active-success)

## Project Overview

This repository demonstrates the implementation of **SQL Subqueries in MySQL** using practical, business-oriented examples from the Retail and E-commerce domains.

The project focuses on understanding how nested queries help retrieve, filter, compare, and analyze business data using multiple levels of SQL logic.

A retail analytics database is created using customer information, sales transactions, and customer support records to demonstrate different types of subqueries and their applications in business analytics.

## Business Objectives

The objective of this project is to understand how SQL subqueries support business decision-making and analytical reporting.

Key business requirements include:

- Identifying customers whose spending is above average.
- Finding products and transactions performing above business benchmarks.
- Analyzing customer purchasing behaviour.
- Identifying customers who have never placed an order.
- Comparing customer spending across geographical regions.
- Calculating customer-level revenue.
- Identifying orders based on multiple business conditions.
- Preventing revenue duplication when joining multiple transactional tables.

## Technology Stack

| Technology | Purpose |
|---|---|
| MySQL 8.0+ | SQL database management |
| MySQL Workbench | Query development and execution |
| SQL | Data retrieval and analysis |
| GitHub | Project documentation and version control |

## Database Structure

**Database Name:** `retail_analytics_db`

The project contains three primary tables:

| Table Name | Description |
|---|---|
| customers | Customer master information |
| orders | Customer order and sales transaction details |
| support_tickets | Customer service and support information |

### 1. Customers Table

Contains customer master data.

**Columns:**
- customer_id
- customer_name
- city
- customer_segment
- registration_date

### 2. Orders Table

Contains customer transaction and order information.

**Columns:**
- order_id
- customer_id
- order_date
- product_category
- total_amount
- order_status

### 3. Support Tickets Table

Contains customer support activity.

**Columns:**
- ticket_id
- customer_id
- ticket_date
- issue_category
- ticket_status

## SQL Concepts Covered

### 1. Introduction to Subqueries

- Definition of SQL Subqueries.
- Inner Query and Outer Query.
- Basic Subquery Syntax.
- Business applications of subqueries.

### 2. Types of Subqueries

| Subquery Type | Description | Business Application |
|---|---|---|
| Scalar Subquery | Returns one row and one column | Orders above average order value |
| Multiple-Row Subquery | Returns multiple rows | Customers purchasing Electronics |
| Multiple-Column Subquery | Returns multiple columns | Matching customer and order date |
| Derived Table Subquery | Subquery inside FROM clause | Customer-wise revenue analysis |
| Correlated Subquery | References the outer query | City-level spending comparison |
| EXISTS | Checks whether matching records exist | Customers with orders |
| NOT EXISTS | Checks whether matching records do not exist | Customers without orders |

### 3. Subquery Operators

- IN
- NOT IN
- EXISTS
- NOT EXISTS
- ANY
- ALL
- Comparison operators (=, >, <, >=, <=)

### 4. Subqueries vs Normal Queries

Understand the differences between:

- JOIN and Subquery approaches.
- GROUP BY and nested aggregation.
- Filtering using WHERE and subqueries.
- Query readability and maintainability.
- Different levels of data granularity.
- Query optimization and execution plans.

## Business Use Cases & Practical SQL Analysis

| No. | Business Scenario | SQL Concept |
|---|---|---|
| 01 | Identify orders above average order value | Scalar Subquery |
| 02 | Identify customers purchasing Electronics | IN |
| 03 | Find customers who have never ordered | NOT EXISTS |
| 04 | Find customers with support tickets | EXISTS |
| 05 | Calculate customer-wise revenue | Derived Table |
| 06 | Find orders greater than all orders of a customer | ALL |
| 07 | Find orders greater than any order of a customer | ANY |
| 08 | Identify orders above city-level average | Correlated Subquery |
| 09 | Calculate customer revenue without duplicate aggregation | Derived Tables |
| 10 | Compare customer spending with business benchmarks | Scalar and Correlated Subqueries |

## Why Businesses Use Subqueries

Subqueries are useful in business analytics for several reasons:

**1. Preventing Row Duplication**

Pre-aggregating transactional data before joining multiple one-to-many relationships helps prevent incorrect revenue and operational metrics.

**2. Multi-Level Business Analysis**

Compare individual employee salaries, customer spending, or regional performance against department-level or company-level averages.

**3. Existence and Exclusion Checks**

Use EXISTS and NOT EXISTS to identify customers, transactions, and business records based on whether related information exists.

**4. Readability and Maintainability**

Separate complex business calculations into logical SQL components.

**5. Dynamic Business Benchmarks**

Calculate thresholds dynamically using AVG, SUM, COUNT, and other aggregate functions instead of hardcoding business values.

## Query Optimization & Performance Analysis

Understand how MySQL processes and optimizes subqueries.

Topics covered:

- Subquery Materialization.
- Semijoin Transformations.
- Derived Table Merging.
- Index Utilization.
- Predicate Pushdown.
- Correlated Subquery Optimization.
- Execution Plan Analysis.

### EXPLAIN Example

```sql
EXPLAIN
SELECT
    customer_id,
    total_amount
FROM orders
WHERE total_amount >
(
    SELECT AVG(total_amount)
    FROM orders
);
```

### EXPLAIN ANALYZE Example

```sql
EXPLAIN ANALYZE
SELECT
    customer_id,
    total_amount
FROM orders
WHERE total_amount >
(
    SELECT AVG(total_amount)
    FROM orders
);
```

These statements help analyze query execution strategies, access methods, actual row counts, and execution timings.

## Repository Structure

```text
SQL_Subqueries_Business_Analytics/
│
├── README.md
│
├── 01_Retail_Database_Creation.sql
│
├── 02_Scalar_Subqueries.sql
│
├── 03_Multiple_Row_Subqueries.sql
│
├── 04_Multiple_Column_Subqueries.sql
│
├── 05_Derived_Table_Subqueries.sql
│
├── 06_Correlated_Subqueries.sql
│
├── 07_EXISTS_NOT_EXISTS_Analysis.sql
│
├── 08_Business_Performance_Analysis.sql
│
└── 09_Subquery_Practice_Exercises.sql
```

## Learning Outcomes

After completing this project, learners will be able to:

- Understand SQL subquery fundamentals.
- Identify different types of subqueries.
- Write nested SQL queries in MySQL Workbench.
- Apply IN, ANY, ALL, EXISTS, and NOT EXISTS.
- Perform customer and revenue analysis.
- Compare individual records against aggregated business benchmarks.
- Understand correlated and non-correlated subqueries.
- Avoid aggregation errors caused by one-to-many join relationships.
- Analyze SQL execution plans using EXPLAIN.
- Choose appropriate SQL techniques based on business requirements.

## Practice Exercises

1. Find all orders greater than the average order amount.
2. Identify customers who purchased Electronics products.
3. Find customers who have never placed an order.
4. Identify customers who have at least one support ticket.
5. Calculate total spending for every customer.
6. Identify orders greater than all orders placed by customer 102.
7. Identify orders greater than at least one order placed by customer 102.
8. Compare order amounts against the average order amount of the customer's city.

## Business Domains Where Subqueries Are Useful

- Retail Analytics
- E-commerce Analytics
- Banking Analytics
- Financial Services
- Insurance Analytics
- Human Resource Analytics
- Customer Behaviour Analytics
- Sales Performance Analytics
- Supply Chain Analytics

## Conclusion

SQL Subqueries are an important component of SQL development and business analytics.

They help analysts break down complex business requirements into smaller logical queries, perform dynamic comparisons, validate related records, and calculate business performance benchmarks.

This project provides practical experience in applying SQL subqueries to retail customer analytics, revenue analysis, and operational reporting using MySQL Workbench.

**The objective is to develop business-oriented SQL skills by understanding not only how to write queries, but also why a particular SQL approach is suitable for a business requirement.**

---

**Project Category:** SQL | Business Analytics | Database Management

**Tools:** MySQL 8.0+ | MySQL Workbench | GitHub

**Status:** Active Learning Project
