# MySQL CASE Statements – Business Analytics

![SQL](https://img.shields.io/badge/SQL-MySQL-blue?logo=mysql)
![Database](https://img.shields.io/badge/Database-MySQL_Workbench-orange?logo=mysql)
![Category](https://img.shields.io/badge/Category-Business_Analytics-green)
![Status](https://img.shields.io/badge/Status-Active-brightgreen)

## Project Overview

This project demonstrates the implementation of **CASE Expressions in SQL using MySQL Workbench** with practical business-oriented examples.

The project focuses on applying conditional logic to business datasets to categorize records, handle missing values, create derived columns, and perform conditional aggregations.

A Retail Business Analytics database is created to demonstrate SQL CASE expressions through Employee, Customer, and Order Management datasets.

## Project Objectives

- Understand the concept and syntax of SQL CASE expressions.
- Explore Simple CASE and Searched CASE expressions.
- Perform business data categorization using conditional logic.
- Replace NULL values with meaningful descriptions.
- Create derived columns dynamically.
- Implement conditional aggregation using CASE with aggregate functions.
- Apply SQL conditional logic to practical business scenarios.

## Technologies & Tools

| Technology | Purpose |
|---|---|
| SQL | Querying and data manipulation |
| MySQL | Relational database management |
| MySQL Workbench | SQL development and execution |
| GitHub | Project documentation and version control |

## Database Information

**Database Name:** `Retail_Business_Analytics`

### Tables Created

| Table Name | Description |
|---|---|
| Employees | Employee details, gender, and salary information |
| Customers | Customer identification and contact information |
| Orders | Customer orders, quantities, and order amounts |

## SQL CASE Expression – Types and Applications

The CASE expression evaluates specified conditions and returns corresponding results based on the first matching condition.

This project covers two fundamental forms of CASE expressions and six practical applications.

### 1. Simple CASE Expression

Compares a single expression against multiple specified values and returns the corresponding result.

**Syntax:**
```sql
CASE value
    WHEN compare_value THEN result
    WHEN compare_value THEN result
    ELSE result
END
```

**Example:**
```sql
SELECT
    CASE 2
        WHEN 1 THEN 'One'
        WHEN 2 THEN 'Two'
        ELSE 'More'
    END AS NumberCategory;
```

### 2. Searched CASE Expression

Evaluates multiple independent conditions using comparison operators and logical expressions.

**Syntax:**
```sql
CASE
    WHEN condition THEN result
    WHEN condition THEN result
    ELSE result
END
```

**Example:**
```sql
SELECT
    CASE
        WHEN BINARY 'B' = 'a' THEN 1
        WHEN BINARY 'B' = 'B' THEN 2
        ELSE 3
    END AS Result;
```

## Business-Oriented SQL Use Cases

### 3. Employee Salary Categorization

**Business Scenario:** HR analytics and employee compensation analysis.

Categorizes employees based on salary ranges.

- Salary greater than 80,000 – High Earner
- Salary between 50,000 and 80,000 – Mid Earner
- Salary below 50,000 – Low Earner

**SQL Concepts:** CASE, WHEN, THEN, BETWEEN, ELSE.

### 4. Replacing NULL Values

**Business Scenario:** Customer Relationship Management (CRM).

Identifies customers who have not provided their contact information and replaces NULL values with a meaningful description.

**SQL Concepts:** CASE, IS NULL, ELSE.

### 5. Creating Derived Columns

**Business Scenario:** Retail Order Management.

Classifies orders based on the quantity ordered.

- Quantity greater than 100 – Bulk Order
- Quantity of 100 or less – Regular Order

**SQL Concepts:** CASE, WHEN, THEN, ELSE, AS.

### 6. Conditional Aggregation

**Business Scenario:** HR Workforce Analytics.

Calculates the total number of male and female employees using conditional aggregation.

**SQL Concepts:** CASE, SUM(), conditional logic.

## Key SQL Concepts Covered

| SQL Concept | Application |
|---|---|
| CASE | Conditional expressions |
| WHEN | Condition evaluation |
| THEN | Returning conditional results |
| ELSE | Default result |
| END | Terminating CASE expressions |
| BETWEEN | Evaluating salary ranges |
| IS NULL | Identifying missing values |
| SUM() | Conditional aggregation |
| COUNT() | Business record counting |
| GROUP BY | Categorized business reporting |

## Business Applications

CASE expressions are useful across multiple business functions:

- **HR Analytics:** Employee salary classification and workforce analysis.
- **Sales Analytics:** Sales performance categorization and order classification.
- **Customer Analytics:** Customer contact management and data quality.
- **Retail Analytics:** Bulk order identification and transaction categorization.
- **Financial Analytics:** Revenue classification and financial reporting.
- **Business Intelligence:** Preparing analytical datasets for Power BI and Tableau dashboards.

## Project Structure

```text
SQL_Business_Analytics/
│
├── 02_SQL_Conditional_Logic/
│   │
│   ├── MySQL_CASE_Statements_Business_Analytics.sql
│   └── README.md
│
└── README.md
```

## Learning Outcomes

After completing this project, learners will be able to:

1. Understand the two fundamental forms of SQL CASE expressions.
2. Apply conditional logic to relational database tables.
3. Categorize business records dynamically.
4. Handle NULL values in SQL queries.
5. Generate derived columns without modifying existing tables.
6. Perform conditional aggregations.
7. Prepare business-oriented datasets for analytical reporting.

## Conclusion

SQL CASE expressions are an important part of business data analysis because they help transform raw data into meaningful business categories.

This project demonstrates how conditional logic can be applied to HR, Customer, and Retail Order Management datasets using MySQL Workbench.

The concepts covered provide a foundation for developing more advanced SQL queries, analytical reports, and business intelligence solutions.

---

**Project Category:** SQL | Business Analytics | Data Analysis  
**Database:** MySQL  
**Development Tool:** MySQL Workbench  
**Repository Status:** Active
