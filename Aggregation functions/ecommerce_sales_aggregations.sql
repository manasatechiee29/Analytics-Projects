-- Create Database

CREATE DATABASE ecommerce_analytics;
USE ecommerce_analytics;

drop table sales_data_sample;

-- Create table – sales_data_sample

CREATE TABLE sales_data_sample (
    ORDERNUMBER INT NOT NULL,
    QUANTITYORDERED INT NOT NULL,
    PRICEEACH DECIMAL(10,2) NOT NULL,
    ORDERLINENUMBER INT NOT NULL,
    SALES DECIMAL(12,2) NOT NULL,
    ORDERDATE DATETIME NOT NULL,
    STATUS VARCHAR(30) NOT NULL,
    QTR_ID TINYINT NOT NULL,
    MONTH_ID TINYINT NOT NULL,
    YEAR_ID SMALLINT NOT NULL,
    PRODUCTLINE VARCHAR(50) NOT NULL,
    MSRP INT NOT NULL,
    PRODUCTCODE VARCHAR(20) NOT NULL,
    CUSTOMERNAME VARCHAR(100) NOT NULL,
    PHONE VARCHAR(30),
    ADDRESSLINE1 VARCHAR(100) CHARACTER SET utf8mb4,
    ADDRESSLINE2 VARCHAR(100) CHARACTER SET utf8mb4,
    CITY VARCHAR(50) NOT NULL,
    STATE VARCHAR(50),
    POSTALCODE VARCHAR(20),
    COUNTRY VARCHAR(50) NOT NULL,
    TERRITORY VARCHAR(20),
    CONTACTLASTNAME VARCHAR(50) NOT NULL,
    CONTACTFIRSTNAME VARCHAR(50) NOT NULL,
    DEALSIZE VARCHAR(20) NOT NULL
);



-- Verifying the records 

SELECT *
FROM sales_data_sample
LIMIT 10;


-- We can also check the total number of records.

SELECT COUNT(*) AS total_records
FROM sales_data_sample;

-- COUNT() Function 

-- check the total number of records

SELECT COUNT(*) AS total_records
FROM sales_data_sample;

-- calculate the number of unique orders

SELECT COUNT(DISTINCT ORDERNUMBER) AS total_orders
FROM sales_data_sample;

-- calculate the number of unique customers
SELECT COUNT(DISTINCT CUSTOMERNAME) AS total_customers
FROM sales_data_sample;

-- calculate the number of unique customers
SELECT COUNT(DISTINCT CUSTOMERNAME) AS total_customers
FROM sales_data_sample;

-- SUM() Function

-- calculate the total sales
SELECT SUM(SALES) AS total_sales
FROM sales_data_sample;

-- analyse sales associated with shipped orders
SELECT
    SUM(
        CASE
            WHEN STATUS = 'Shipped'
            THEN SALES
            ELSE 0
        END
    ) AS shipped_sales
FROM sales_data_sample;


-- AVG() Function

-- calculates the average sales value across individual rows 
SELECT
    AVG(order_total) AS average_order_value
FROM (
    SELECT
        ORDERNUMBER,
        SUM(SALES) AS order_total
    FROM sales_data_sample
    GROUP BY ORDERNUMBER
) AS order_summary;

-- MIN() Function

-- identify the minimum sales amount in our dataset

SELECT
    MIN(SALES) AS minimum_sales
FROM sales_data_sample;


-- identify the minimum quantity ordered

SELECT
    MIN(QUANTITYORDERED) AS minimum_quantity
FROM sales_data_sample;


-- combine MIN with GROUP BY to analyse the minimum sales value across different product lines
SELECT
    PRODUCTLINE,
    MIN(SALES) AS minimum_sales
FROM sales_data_sample
GROUP BY PRODUCTLINE;

-- MAX() Function

--  identify the highest sales transaction
SELECT
    MAX(SALES) AS maximum_sales
FROM sales_data_sample;

--  identify the highest quantity ordered
SELECT
    MAX(QUANTITYORDERED) AS maximum_quantity
FROM sales_data_sample;


-- analyse the highest sales amount across different product lines
SELECT
    PRODUCTLINE,
    MAX(SALES) AS maximum_sales
FROM sales_data_sample
GROUP BY PRODUCTLINE;

/* Category 3 – String and JSON Aggregate Functions */ 

-- GROUP_CONCAT()

-- which product codes are associated with each product line


SELECT
    PRODUCTLINE,
    GROUP_CONCAT(
        DISTINCT PRODUCTCODE
        ORDER BY PRODUCTCODE
        SEPARATOR ', '
    ) AS product_codes
FROM sales_data_sample
GROUP BY PRODUCTLINE;


-- JSON_ARRAYAGG()

-- display the different product codes associated with each product line in JSON array format

SELECT
    PRODUCTLINE,
    JSON_ARRAYAGG(PRODUCTCODE) AS product_codes_json
FROM sales_data_sample
GROUP BY PRODUCTLINE;

--  JSON_ARRAYAGG with customer-level reporting

SELECT
    CUSTOMERNAME,
    JSON_ARRAYAGG(ORDERNUMBER) AS order_numbers
FROM sales_data_sample
GROUP BY CUSTOMERNAME;

-- JSON_OBJECTAGG()
-- create a JSON object containing product codes and their corresponding maximum retail prices

SELECT
    PRODUCTLINE,
    JSON_OBJECTAGG(
        PRODUCTCODE,
        MSRP
    ) AS product_price_mapping
FROM sales_data_sample
GROUP BY PRODUCTLINE;











