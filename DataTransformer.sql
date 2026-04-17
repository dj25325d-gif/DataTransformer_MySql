-- DataTransformer Project

CREATE DATABASE DataTransformer;
USE DataTransformer;

-- TABLES

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    RegistrationDate DATE
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Department VARCHAR(50),
    HireDate DATE,
    Salary DECIMAL(10,2)
);

-- SAMPLE DATA

INSERT INTO Customers VALUES
(1,'John','Doe',' john.doe@email.com ','2022-03-15'),
(2,'Jane','Smith','jane.smith@email.com','2021-11-02'),
(3,'Amit','Shah','amit.shah@email.com','2023-01-10'),
(4,'Priya','Patel','priya.patel@email.com','2022-07-22'),
(5,'Rahul','Verma','rahul.verma@email.com','2021-09-18'),
(6,'Sneha','Kapoor','sneha.k@email.com','2020-05-11'),
(7,'Arjun','Reddy','arjun.r@email.com','2023-02-05'),
(8,'Neha','Mehta','neha.m@email.com','2022-08-14'),
(9,'Vikram','Singh','vikram.s@email.com','2021-12-01'),
(10,'Pooja','Nair','pooja.n@email.com','2023-03-25'),
(11,'Rohan','Das','rohan.d@email.com','2022-06-19'),
(12,'Kiran','Joshi','kiran.j@email.com','2020-10-10'),
(13,'Anjali','Iyer','anjali.i@email.com','2021-04-30'),
(14,'Deepak','Yadav','deepak.y@email.com','2023-01-28'),
(15,'Meena','Chopra','meena.c@email.com','2022-09-09'),
(16,'Suresh','Pillai','suresh.p@email.com','2021-07-07'),
(17,'Kavita','Rao','kavita.r@email.com','2023-02-18'),
(18,'Nikhil','Gupta','nikhil.g@email.com','2022-11-11'),
(19,'Divya','Menon','divya.m@email.com','2020-12-12'),
(20,'Manish','Agarwal','manish.a@email.com','2021-08-08');

INSERT INTO Orders VALUES
(101,1,'2023-07-01',150.50),
(102,2,'2023-07-03',200.75),
(103,3,'2023-08-05',500.00),
(104,4,'2023-09-06',750.25),
(105,5,'2023-10-07',1200.00),
(106,6,'2023-11-08',300.40),
(107,7,'2023-07-09',450.00),
(108,8,'2023-02-10',600.60),
(109,9,'2023-03-11',50.00),
(110,10,'2023-05-12',999.99),
(111,11,'2023-07-13',250.00),
(112,12,'2023-12-14',1300.00),
(113,13,'2023-01-15',700.00),
(114,14,'2023-02-16',400.00),
(115,15,'2023-01-17',850.00),
(116,16,'2023-11-18',100.00),
(117,17,'2023-12-19',2000.00),
(118,18,'2023-07-20',150.00),
(119,19,'2023-10-21',950.00),
(120,20,'2023-02-22',1100.00);

INSERT INTO Employees VALUES
(1,'Mark','Johnson','Sales','2020-01-15',50000),
(2,'Susan','Lee','HR','2021-03-20',55000),
(3,'Raj','Malhotra','IT','2019-06-10',70000),
(4,'Simran','Kaur','Finance','2020-08-25',65000),
(5,'Ankit','Sharma','Sales','2021-09-15',48000),
(6,'Megha','Joshi','HR','2022-01-01',52000),
(7,'Ravi','Kumar','IT','2018-12-12',80000),
(8,'Pallavi','Desai','Finance','2021-05-05',60000),
(9,'Harsh','Gupta','Sales','2020-11-11',45000),
(10,'Tina','Dutta','HR','2022-02-02',53000),
(11,'Kunal','Mehta','IT','2019-03-03',72000),
(12,'Alok','Singh','Finance','2020-07-07',68000),
(13,'Neeraj','Verma','Sales','2021-10-10',47000),
(14,'Isha','Kapoor','HR','2022-04-04',54000),
(15,'Varun','Reddy','IT','2018-08-08',90000),
(16,'Asha','Nair','Finance','2019-09-09',62000),
(17,'Sunil','Das','Sales','2020-03-03',51000),
(18,'Preeti','Rao','HR','2021-06-06',56000),
(19,'Mohit','Yadav','IT','2019-12-12',75000),
(20,'Ritu','Shah','Finance','2022-05-05',58000);

-- Show all tables
SELECT * FROM Customers;
SELECT * FROM Orders;
SELECT * FROM Employees;

-- 1. INNER JOIN: Retrieve all orders and customer details where orders exist.
SELECT * FROM Orders o INNER JOIN Customers c ON o.CustomerID = c.CustomerID;

-- 2. LEFT JOIN: Retrieve all customers and their corresponding orders (if any).
SELECT * FROM Customers c LEFT JOIN Orders o ON c.CustomerID = o.CustomerID;

-- 3. RIGHT JOIN: Retrieve all orders and their corresponding customers (if any).
SELECT * FROM Orders o RIGHT JOIN Customers c ON o.CustomerID = c.CustomerID;

-- 4. FULL OUTER JOIN: Retrieve all customers and all orders, regardless of matching.
SELECT * FROM Customers c LEFT JOIN Orders o ON c.CustomerID = o.CustomerID
UNION
SELECT * FROM Customers c RIGHT JOIN Orders o ON c.CustomerID = o.CustomerID;

-- 5. Subquery to find customers who have placed orders worth more than the average amount.
SELECT * FROM Customers WHERE CustomerID IN ( SELECT CustomerID FROM Orders WHERE TotalAmount > (SELECT AVG(TotalAmount) FROM Orders));

-- 6. Subquery to find employees with salaries above the average salary.
SELECT * FROM Employees WHERE Salary > (SELECT AVG(Salary) FROM Employees);

-- 7. Extract the year and month from the OrderDate.
SELECT OrderID, YEAR(OrderDate) AS Year, MONTH(OrderDate) AS Month FROM Orders;

-- 8. Calculate the difference in days between two dates (order date and current date).
SELECT OrderID, DATEDIFF(CURDATE(), OrderDate) AS DaysDifference FROM Orders;

-- 9. Format the OrderDate to a more readable format (e.g., DD-MMM-YYYY).
SELECT OrderID, DATE_FORMAT(OrderDate, '%d-%m-%y') AS FormattedDate FROM Orders;

SELECT OrderID, DATE_FORMAT(OrderDate, '%D-%M-%Y') AS FormattedDate FROM Orders;

-- 10. Concatenate FirstName and LastName to form a full name.
SELECT CONCAT(FirstName,' ',LastName) AS FullName FROM Customers;

-- 11. Replace part of a string (e.g., replace 'John' with 'Jonathan').
SELECT REPLACE(FirstName,'John','Jonathan') AS UpdatedName FROM Customers;

-- 12. Convert FirstName to uppercase and LastName to lowercase.
SELECT UPPER(FirstName), LOWER(LastName) FROM Customers;

-- 13. Trim extra spaces from the Email field.
SELECT TRIM(Email) AS CleanEmail FROM Customers;

-- 14. Calculate the running total of TotalAmount for each order.
SELECT OrderID, TotalAmount, SUM(TotalAmount) OVER (ORDER BY OrderID) AS RunningTotal FROM Orders;

-- 15. Rank orders based on TotalAmount using the RANK() function.
SELECT OrderID, TotalAmount, RANK() OVER (ORDER BY TotalAmount DESC) AS RankPosition FROM Orders;

-- 16. Assign a discount based on TotalAmount in orders (e.g., > 1000: 10% off, > 500: 5% off).
SELECT OrderID, TotalAmount,
CASE 
    WHEN TotalAmount > 1000 THEN '10% Discount'
    WHEN TotalAmount > 500 THEN '5% Discount'
    ELSE 'No Discount'
END AS Discount
FROM Orders;

-- 17. Categorize employees' salaries as high, medium, or low.
SELECT EmployeeID, Salary,
CASE 
    WHEN Salary >= 70000 THEN 'High'
    WHEN Salary >= 50000 THEN 'Medium'
    ELSE 'Low'
END AS SalaryCategory
FROM Employees;