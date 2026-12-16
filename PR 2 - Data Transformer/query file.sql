-- =====================================================
-- Project : Data Transformer
-- Database: MySQL
-- =====================================================


-- STEP 1 -Create database
CREATE DATABASE IF NOT EXISTS data_transformer;
USE data_transformer;

-- STEP 2 - Create tables

-- Customers table
CREATE TABLE Customers (
    CustomerID       INT PRIMARY KEY,
    FirstName        VARCHAR(50),
    LastName         VARCHAR(50),
    Email            VARCHAR(100),
    RegistrationDate DATE
);

-- Orders table 
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- Employees table
CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Department VARCHAR(50),
    HireDate DATE,
    Salary DECIMAL(10,2)
);


-- STEP 3 - Insert sample data

INSERT INTO Customers VALUES
(1, 'John', 'Doe', 'john.doe@email.com', '2022-03-15'),
(2, 'Jane', 'Smith', 'jane.smith@email.com', '2021-11-02'),
(3, 'Rahul', 'Sharma','rahul.sharma@email.com','2023-01-10'),
(4, 'Priya', 'Patel', 'priya.patel@email.com','2023-05-21'),
(5, 'Amit',  'Verma', '   amit.verma@email.com   ', '2022-08-30');

INSERT INTO Orders VALUES
(101, 1, '2023-07-01', 150.50),
(102, 2, '2023-07-03', 200.75),
(103, 3, '2023-07-10', 1200.00),
(104, 1, '2023-08-05', 650.00),
(105, 5, '2023-08-15', 520.25),
(106, 3, '2023-09-01', 90.00);

INSERT INTO Employees VALUES
(1, 'Mark', 'Johnson', 'Sales', '2020-01-15', 50000.00),
(2, 'Susan', 'Lee', 'HR', '2021-03-20', 55000.00),
(3, 'Neha', 'Gupta', 'IT', '2019-06-10', 75000.00),
(4, 'Ravi', 'Kumar', 'Finance', '2022-09-05', 30000.00),
(5, 'Anita', 'Shah', 'Sales', '2023-02-01', 42000.00);

-- QUERIES

-- 1. INNER JOIN
SELECT o.OrderID, o.OrderDate, o.TotalAmount,
       c.CustomerID, c.FirstName, c.LastName, c.Email
FROM Orders o
INNER JOIN Customers c ON o.CustomerID = c.CustomerID;


-- 2. LEFT JOIN
SELECT c.CustomerID, c.FirstName, c.LastName,
       o.OrderID, o.OrderDate, o.TotalAmount
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID;


-- 3. RIGHT JOIN
SELECT c.CustomerID, c.FirstName, c.LastName,
       o.OrderID, o.OrderDate, o.TotalAmount
FROM Customers c
RIGHT JOIN Orders o ON c.CustomerID = o.CustomerID;


-- 4. FULL OUTER JOIN
SELECT c.CustomerID, c.FirstName, o.OrderID, o.TotalAmount
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID
UNION
SELECT c.CustomerID, c.FirstName, o.OrderID, o.TotalAmount
FROM Customers c
RIGHT JOIN Orders o ON c.CustomerID = o.CustomerID;


-- 5. Subquery
SELECT CustomerID, FirstName, LastName FROM Customers
WHERE CustomerID IN (
    SELECT CustomerID
    FROM Orders
    WHERE TotalAmount > (SELECT AVG(TotalAmount) FROM Orders)
);


-- 6. Subquery
SELECT EmployeeID, FirstName, LastName, Salary FROM Employees
WHERE Salary > (SELECT AVG(Salary) FROM Employees);


-- 7. Extract year and month from OrderDate
SELECT OrderID, OrderDate,
       YEAR(OrderDate)  AS OrderYear,
       MONTH(OrderDate) AS OrderMonth
FROM Orders;


-- 8. Difference in days between order date and today
SELECT OrderID, OrderDate,
       DATEDIFF(CURDATE(), OrderDate) AS DaysSinceOrder
FROM Orders;


-- 9. Format OrderDate as DD-MMM-YYYY (example: 01-Jul-2023)
SELECT OrderID,
       DATE_FORMAT(OrderDate, '%d-%b-%Y') AS FormattedDate
FROM Orders;


-- 10. Concatenate FirstName and LastName to make full name
SELECT CustomerID,
       CONCAT(FirstName, ' ', LastName) AS FullName
FROM Customers;


-- 11. Replace part of a string (John -> Jonathan)
SELECT CustomerID, FirstName,
       REPLACE(FirstName, 'John', 'Jonathan') AS NewFirstName
FROM Customers;


-- 12. FirstName in UPPERCASE and LastName in lowercase
SELECT CustomerID,
       UPPER(FirstName) AS FirstNameUpper,
       LOWER(LastName)  AS LastNameLower
FROM Customers;


-- 13. Remove extra spaces from Email
SELECT CustomerID, Email,
       TRIM(Email) AS CleanEmail
FROM Customers;


-- 14. Running total of TotalAmount (order by date)
SELECT OrderID, OrderDate, TotalAmount,
       SUM(TotalAmount) OVER (ORDER BY OrderDate, OrderID) AS RunningTotal
FROM Orders;


-- 15. Rank orders by TotalAmount (highest amount = rank 1)
SELECT OrderID, TotalAmount,
       RANK() OVER (ORDER BY TotalAmount DESC) AS OrderRank
FROM Orders;


-- 16. Discount based on TotalAmount
SELECT OrderID, TotalAmount,
       CASE
           WHEN TotalAmount > 1000 THEN '10% Discount'
           WHEN TotalAmount > 500  THEN '5% Discount'
           ELSE 'No Discount'
       END AS Discount,
       CASE
           WHEN TotalAmount > 1000 THEN TotalAmount - (TotalAmount * 0.10)
           WHEN TotalAmount > 500  THEN TotalAmount - (TotalAmount * 0.05)
           ELSE TotalAmount
       END AS FinalAmount
FROM Orders;


-- 17. Categorize employee salary as High, Medium or Low

SELECT EmployeeID, FirstName, Salary,
       CASE
           WHEN Salary >= 60000 THEN 'High'
           WHEN Salary >= 40000 THEN 'Medium'
           ELSE 'Low'
       END AS SalaryCategory
FROM Employees;