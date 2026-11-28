CREATE DATABASE IF NOT EXISTS hr_validation_db;
USE hr_validation_db;

-- Drop tables in reverse dependency order for clean re-runs
DROP TABLE IF EXISTS dept_manager;
DROP TABLE IF EXISTS dept_emp;
DROP TABLE IF EXISTS salaries;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS titles;

-- 1. Lookup Table: Departments (9 rows)
CREATE TABLE departments (
    dept_no CHAR(4) PRIMARY KEY,
    dept_name VARCHAR(40) NOT NULL UNIQUE
);

-- 2. Lookup Table: Titles (7 rows)
CREATE TABLE titles (
    title_id CHAR(5) PRIMARY KEY,
    title VARCHAR(50) NOT NULL UNIQUE
);

-- 3. Core Entity: Employees (300,024 rows)
CREATE TABLE employees (
    emp_no INT PRIMARY KEY,
    emp_title_id CHAR(5) NOT NULL,
    birth_date DATE NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    sex ENUM('M', 'F') NOT NULL,
    hire_date DATE NOT NULL,
    CONSTRAINT fk_emp_title FOREIGN KEY (emp_title_id) REFERENCES titles(title_id)
);

-- 4. Fact Table: Salaries (300,024 rows)
CREATE TABLE salaries (
    emp_no INT PRIMARY KEY,
    salary DECIMAL(12, 2) NOT NULL,
    CONSTRAINT fk_sal_emp FOREIGN KEY (emp_no) REFERENCES employees(emp_no)
);

-- 5. Bridge Table: Department Employees (331,603 rows - Many-to-Many history)
CREATE TABLE dept_emp (
    emp_no INT NOT NULL,
    dept_no CHAR(4) NOT NULL,
    PRIMARY KEY (emp_no, dept_no),
    CONSTRAINT fk_de_emp FOREIGN KEY (emp_no) REFERENCES employees(emp_no),
    CONSTRAINT fk_de_dept FOREIGN KEY (dept_no) REFERENCES departments(dept_no)
);

-- 6. Bridge Table: Department Managers (24 rows)
CREATE TABLE dept_manager (
    dept_no CHAR(4) NOT NULL,
    emp_no INT NOT NULL,
    PRIMARY KEY (dept_no, emp_no),
    CONSTRAINT fk_dm_dept FOREIGN KEY (dept_no) REFERENCES departments(dept_no),
    CONSTRAINT fk_dm_emp FOREIGN KEY (emp_no) REFERENCES employees(emp_no)
);

SELECT * FROM departments;
SELECT * FROM titles;
SELECT * FROM employees; 
SELECT * FROM salaries;
SELECT * FROM dept_emp; 
SELECT * FROM dept_manager;


SELECT count(*) as departments_count FROM departments ;
SELECT count(*) as titles_count FROM titles ;
SELECT count(*) as employees_count FROM employees ; 
SELECT count(*) as salaries_count FROM salaries ;
SELECT count(*) as dept_emp_count FROM dept_emp ; 
SELECT count(*) as dept_manager_count FROM dept_manager ;

-- Test Cases
/* 1. Row Count Reconciliation */ 
-- Table-Level Row Count Reconciliation
SELECT 'departments' AS table_name, COUNT(*) AS actual_rows, 9 AS expected_rows FROM departments
UNION ALL
SELECT 'titles', COUNT(*), 7 FROM titles
UNION ALL
SELECT 'employees', COUNT(*), 300024 FROM employees
UNION ALL
SELECT 'salaries', COUNT(*), 300024 FROM salaries
UNION ALL
SELECT 'dept_emp', COUNT(*), 331603 FROM dept_emp
UNION ALL
SELECT 'dept_manager', COUNT(*), 24 FROM dept_manager;

/* 2. Duplicate Record check */
-- Duplicate Employee IDs
SELECT emp_no, COUNT(*) AS duplicate_count
FROM employees
GROUP BY emp_no
HAVING COUNT(*) > 1;

-- Duplicate Salary Entries per Employee
SELECT emp_no, COUNT(*) AS duplicate_count
FROM salaries
GROUP BY emp_no
HAVING COUNT(*) > 1;

-- Duplicate Employee-Department 
SELECT emp_no, dept_no, COUNT(*) AS duplicate_count
FROM dept_emp
GROUP BY emp_no, dept_no
HAVING COUNT(*) > 1;


/* 3. Null & Mandatory Field CHECK */
-- Mandatory Field & Blank String Audit across Employees & Salaries
SELECT 
    SUM(CASE WHEN e.emp_no IS NULL THEN 1 ELSE 0 END) AS null_emp_no,
    SUM(CASE WHEN e.emp_title_id IS NULL OR TRIM(e.emp_title_id) = '' THEN 1 ELSE 0 END) AS blank_title_id,
    SUM(CASE WHEN e.first_name IS NULL OR TRIM(e.first_name) = '' THEN 1 ELSE 0 END) AS blank_first_name,
    SUM(CASE WHEN e.last_name IS NULL OR TRIM(e.last_name) = '' THEN 1 ELSE 0 END) AS blank_last_name,
    SUM(CASE WHEN s.salary IS NULL THEN 1 ELSE 0 END) AS null_salary
FROM employees e
LEFT JOIN salaries s ON e.emp_no = s.emp_no;

/* 4. Column Total / Metric Reconciliation */
-- Exact Payroll Reconciliation (Raw Salaries vs. Employee-Title Reporting View)
SELECT 
    (SELECT SUM(salary) FROM salaries) AS raw_total_payroll,
    SUM(s.salary) AS reporting_total_payroll,
    SUM(s.salary) - (SELECT SUM(salary) FROM salaries) AS variance
FROM employees e
INNER JOIN salaries s ON e.emp_no = s.emp_no
INNER JOIN titles t ON e.emp_title_id = t.title_id;

-- shows how an unvalidated join inflates payroll by ~1.67 Billion!
SELECT 
    (SELECT SUM(salary) FROM salaries) AS true_payroll,
    SUM(s.salary) AS inflated_payroll_with_dept_join,
    SUM(s.salary) - (SELECT SUM(salary) FROM salaries) AS overreported_amount
FROM employees e
INNER JOIN salaries s ON e.emp_no = s.emp_no
INNER JOIN dept_emp de ON e.emp_no = de.emp_no;

/* 5. Data Type & Format Validation */
-- Salary Bounds & Negative/Zero Value Check
SELECT emp_no, salary
FROM salaries
WHERE salary <= 0 OR salary > 500000;

-- Date Logic & Legal Working Age Check (Hire Date vs. Birth Date)
SELECT 
    emp_no,
    birth_date,
    hire_date,
    TIMESTAMPDIFF(YEAR, birth_date, hire_date) AS age_at_hire
FROM employees
WHERE hire_date > CURRENT_DATE()
   OR birth_date >= hire_date
   OR TIMESTAMPDIFF(YEAR, birth_date, hire_date) < 18;

-- Categorical Domain Check (Sex & ID Format Patterns)
SELECT emp_no, emp_title_id, sex
FROM employees
WHERE sex NOT IN ('M', 'F')
   OR emp_title_id NOT REGEXP '^[a-z][0-9]{4}$';


