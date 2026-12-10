CREATE DATABASE IF NOT EXISTS retail_anlytics_db; 
USE retail_anlytics_db;

DROP TABLE IF EXISTS customers; 
DROP TABLE IF EXISTS orders; 
DROP TABLE IF EXISTS support_tickets; 

-- Create Customers table 
CREATE TABLE customers(
	customer_id INT PRIMARY KEY, 
    customer_name VARCHAR(100), 
    city VARCHAR(50), 
    customer_segment VARCHAR(30), 
    registration_date DATE 
); 

-- INSERT SAMPLE RECORDS 
INSERT INTO customers values 
(101, 'A', 'Bengaluru', 'Premium', '2024-01-10'),
(102, 'B', 'Mumbai', 'Regular', '2024-02-15'), 
(103, 'C', 'Delhi', 'Premium', '2024-03-20'), 
(104, 'D', 'Hyderabad', 'Regular', '2024-04-05'), 
(105, 'E', 'Chennai', 'Premium', '2024-05-12'), 
(106, 'F', 'Pune', 'Regular', '2024-06-18'), 
(107, 'G', 'Ahmedabad', 'Regular', '2024-07-22'), 
(108, 'H', 'Kolkata', 'Premium', '2024-08-14'); 


-- CREATE ORDERS TABLE 
CREATE TABLE Orders(
	order_id INT PRIMARY  KEY, 
    customer_id INT, 
    order_date DATE, 
    product_category VARCHAR(50), 
    total_amount DECIMAL(12, 2),
    order_status VARCHAR(30),
    
    FOREIGN KEY (customer_id)
    REFERENCES customers(customer_id)
); 

INSERT INTO orders values 
(1001, 101, '2025-01-05', 'Electronics', 45000, 'Delivered'), 
(1002, 101, '2025-02-10', 'Furniture', 25000, 'Delivered'), 
(1003, 102, '2025-01-12', 'Clothing', 8000, 'Delivered'), 
(1004, 102, '2025-03-15', 'Electronics', 12000, 'Delivered'), 
(1005, 103, '2025-02-20', 'Electronics', 65000,'Delivered'), 
(1006, 103, '2025-02-20', 'Books', 5000, 'Delivered'), 
(1007, 104, '2025-03-10', 'Clothing', 15000, 'Delivered'), 
(1008, 105,'2025-05-05', 'Furniture', 35000, 'Delivered'), 
(1009, 105, '2025-06-12', 'Electronics', 55000, 'Delivered'), 
(1010, 106, '2025-06-20', 'Books', 3000, 'Delivered'), 
(1011, 101, '2025-07-15', 'Electronics', 20000, 'Delivered'), 
(1012, 107, '2025-08-01', 'Clothing', 6000, 'Delivered');

-- Create Support tickets table 
CREATE TABLE support_tickets(
	ticket_id INT PRIMARY KEY, 
    customer_id INT, 
    ticket_date DATE, 
    issue_category VARCHAR(50), 
    ticket_status VARCHAR(30), 
    FOREIGN KEY (customer_id) 
    REFERENCES customers(customer_id)
); 


INSERT INTO support_tickets VALUES 
(501, 101, '2025-01-10', 'Delivery', 'Closed'),
(502, 101, '2025-02-15', 'Payment', 'Closed'), 
(503, 101, '2025-03-20', 'Product','Open'),
(504, 102, '2025-01-18', 'Refund', 'Closed'), 
(505, 103, '2025-02-25', 'Delivery', 'Open'),
(506, 103, '2025-03-15', 'Payment', 'Closed'),
(507, 104, '2025-03-15', 'Payment', 'Closed'), 
(508, 105, '2025-05-10', 'Delivery', 'Open'),
(509, 105, '2025-08-05', 'Payment', 'Closed'), 
(510, 107, '2025-08-05', 'Payment', 'Open');


-- Verify the tables 
SELECT * FROM customers; 
SELECT * FROM orders; 
SELECT * FROM support_tickets;


 -- TYPE 01 SCALAR SUBQUERY 
 
 
SELECT 
	order_id, 
    customer_id,
    total_amount
FROM orders 
WHERE total_amount > 
(
	SELECT AVG(total_amount)
    FROM Orders 
); 


-- TYPE 02 : MULTIPLE ROW SUBQUERY 
SELECT 
	customer_id, 
    customer_name 
FROM customers 
WHERE customer_id IN 
(
	SELECT customer_id 
    FROM orders 
    WHERE product_category = 'Electronics' 
);


-- TYPE 03 : Multiple Column Subquery 
SELECT 
	order_id, 
    customer_id, 
    order_date, 
    total_amount 
FROM orders 
WHERE (customer_id, order_date) IN 
(
	SELECT 
		customer_id, 
        order_date
	FROM orders 
    WHERE product_category = 'Electronics'
); 

-- Type 04 : Derived Table Subquery (FROM Clause) 
SELECT 
	customer_id, 
    total_spending 
FROM 
(
	SELECT 
		customer_id, 
        SUM(total_amount) AS total_spending 
	FROM orders 
	GROUP BY customer_id 
) AS customer_sales 
WHERE total_spending > 50000; 


-- TYPE 05 - Correlated Subquery

SELECT 
	c.customer_id, 
    c.customer_name, 
    c.city, 
    (	
		SELECT AVG(customer_total) 
        FROM 
		(	
				SELECT 
					c2.customer_id, 
                    SUM(o2.total_amount) AS customer_total 
				FROM customers c2 
                JOIN orders o2
					ON c2.customer_id = o2.customer_id 
				WHERE c2.city = c.city 
                GROUP BY c2.customer_id 
			) AS city_customer_sales 
		) AS city_avg_spending, 
		(
			SELECT SUM(o.total_amount) 
            FROM orders o 
            WHERE o.customer_id = c.customer_id
		) AS total_spending 
	FROM customers c 
    WHERE EXISTS 
    (
		SELECT 1 
        FROM orders o 
        WHERE o.customer_id = c.customer_id 
	) 
    AND 
    ( 
		SELECT SUM(o.total_amount) 
        FROM orders o 
        WHERE o.customer_id = c.customer_id 
	) 
    > 
    ( 
		SELECT AVG(customer_total) 
        FROM 
        ( 
			SELECT 
				c2.customer_id, 
                SUM(o2.total_amount) AS customer_total 
			FROM customers c2 
            JOIN orders o2 
				ON c2.customer_id = o2.customer_id 
			WHERE c2.city = c.city 
            GROUP BY c2.customer_id 
		) AS city_customer_sales 
); 
                




