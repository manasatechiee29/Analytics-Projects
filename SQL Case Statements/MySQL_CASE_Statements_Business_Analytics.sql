create database Retail_Business_Analytics;
Use Retail_Business_Analytics;


drop table if exists Employees; 
drop table if exists Customers; 
drop table if exists Orders;

create table if not exists Employees(
	EmployeeID INT PRIMARY KEY, 
    EmployeeName VARCHAR(100), 
    Gender VARCHAR(20), 
    Salary DECIMAL(12,2)
); 


INSERT INTO Employees
(EmployeeID, EmployeeName, Gender, Salary)
VALUES 
(1, 'A', 'Male', 95000), 
(2, 'B', 'Female', 75000), 
(3, 'C', 'Male', 45000), 
(4, 'D', 'Female', 85000),
(5, 'E', 'Male', 55000), 
(6, 'F', 'Female',40000), 
(7, 'G', 'Male', 110000), 
(8, 'H', 'Female', 65000); 


CREATE TABLE IF NOT EXISTS Customers(
	CustomerID INT PRIMARY KEY, 
    CustomerName VARCHAR(100), 
    ContactNumber VARCHAR(20)
); 


INSERT INTO Customers
(CustomerID, CustomerName, ContactNumber)
VALUES 
(101, 'ABC Retail', '9876543210'),
(102, 'Global Stores', NULL), 
(103, 'Smart Mart', '9876501234'), 
(104, 'City Shopping', NULL),
(105, 'Mega Retail', '9876512345'); 

-- CREATE TABLE ORDERS 
CREATE TABLE IF NOT EXISTS ORDERS(
	OrderID INT PRIMARY KEY, 
    CustomerID INT, 
	Quantity INT, 
    OrderAmount DECIMAL(12,2), 
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
); 


-- INSERT SAMPLE ORDER RECORDS 

INSERT INTO ORDERS 
(OrderID, CustomerID, Quantity, OrderAmount)
VALUES 
(1001, 101, 150, 75000), 
(1002, 102, 50, 25000), 
(1003, 103, 200, 120000), 
(1004, 104, 75, 35000), 
(1005, 105, 120, 90000), 
(1006, 101, 30, 15000); 


SELECT * FROM Employees;
SELECT * FROM Customers; 
SELECT * FROM Orders;

# TYPE 01 - SIMPLE CASE STATEMENT 

SELECT 
	CASE 2 
		WHEN 1 THEN 'One' 
        WHEN 2 THEN 'Two' 
		ELSE 'More' 
	END AS NumberCategory; 
    
    
-- Type 02 - Searched CASE Statement 
SELECT 
	CASE 
		WHEN BINARY 'B' = 'a' THEN 1  
        WHEN BINARY 'B' = 'B' THEN 2
        ELSE 3 
	END AS Result;
    
-- TYPE 03 - Data Categorization using case 
SELECT 
	EmployeeName, 
    Salary, 
    CASE 
		WHEN Salary > 80000 THEN 'High Earner' 
        WHEN Salary  BETWEEN 50000 AND 80000 THEN 
	'Mid Earner'
		ELSE 'Low Earner' 
	END AS SalaryCategory
FROM Employees; 

    
-- Type 04 - Replacing NULL Values using CASE 

SELECT 
	CustomerID, 
    CASE 
		WHEN ContactNumber IS NULL THEN 'No Contact' 
        ELSE ContactNumber 
	END AS ContactInfo 
FROM Customers; 


-- Type 05 - Creating Derived Columns using CASE 
SELECT 
	OrderID, 
    Quantity, 
    CASE 
		WHEN Quantity > 100 THEN 'Bulk Order' 
        ELSE 'Regular Order' 
	END AS OrderType 
FROM Orders; 


-- TYPE 06 - Conditional Aggregation using CASE 
SELECT 
	SUM(
		CASE 
			WHEN Gender = 'Male' THEN 1 
            ELSE 0 
		END 
	) AS MaleCount, 
    
    SUM(
		CASE
			WHEN Gender = 'Female' THEN 1 
            ELSE 0 
		END 
	) AS FemaleCount 
FROM Employees; 


