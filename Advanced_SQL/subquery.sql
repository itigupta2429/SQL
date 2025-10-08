USE SalesDB

--Scaler subquery
SELECT AVG(Sales)
FROM Sales.Orders

--Row Subquery
SELECT CustomerID
FROM Sales.Orders

--Table Subquery
SELECT OrderDate, OrderID
FROM Sales.Orders

--Subquery in FROM clause
--Find the products that have a price higher than the average price of all products

SELECT * FROM
(SELECT ProductID, Price,
AVG(Price) OVER() AvgPrice
FROM Sales.Products)t WHERE Price>AvgPrice

--Rank the customers based on their total amount of sales

SELECT *,
RANK() OVER(ORDER BY TotalSales DESC) CustomerRank
FROM (
SELECT CustomerID, Sum(Sales) TotalSales
FROM Sales.Orders
GROUP BY CustomerID)t

--Subquery in SELECT clause
--Show the product ids, names, prices and total number of orders
SELECT ProductID, Product, Price, (Select Count(*)  FROM Sales.Orders) TotalOrder
FROM Sales.Products 

--Show all customer details and find the total orders for each customer

SELECT c.*, o.OrderCount
FROM Sales.Customers c
LEFT JOIN (
SELECT CustomerID,
COUNT(*) OrderCount
FROM Sales.Orders
GROUP BY CustomerID) o
ON c.CustomerID=o.CustomerID

--Subquery in WHERE clause
--Find the products that have a price higher than the average price of all products

SELECT * 
FROM Sales.Products
WHERE price > (SELECT AVG(Price) FROM Sales.Products)

--Show the details of orders made by customers in germany
SELECT *
FROM Sales.Orders
WHERE CustomerID IN (SELECT CustomerID FROM Sales.Customers WHERE Country='Germany')

--Find female employees whose salaries are greater than the salaries of any male employees

SELECT * 
FROM Sales.Employees
WHERE Gender ='F'AND Salary > ANY (SELECT Salary FROM Sales.Employees WHERE Gender='M')

--Find female employees whose salaries are greater than the salaries of all male employees

SELECT * 
FROM Sales.Employees
WHERE Gender ='F'AND Salary > ALL (SELECT Salary FROM Sales.Employees WHERE Gender='M')

--Show all customer details and find the total orders for each customer

SELECT *,
( SELECT count(*) FROM Sales.Orders o WHERE o.CustomerID=c.CustomerID) TotalSales 
FROM Sales.Customers c

--Show the details of orders made by customers in Germany

SELECT *
FROM Sales.Orders o
WHERE EXISTS 
(SELECT 1 FROM Sales.Customers c WHERE Country='Germany' AND o.CustomerID=c.CustomerID)