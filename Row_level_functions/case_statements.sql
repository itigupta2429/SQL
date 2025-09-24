USE SalesDB

--Generate a report showing total sales for each category: 
--high: sales>50
--medium: sales between 20 & 50
--Low: sales equal or lower that 20
--sort lowest to highest
SELECT Category, SUM(Sales) AS TotalSales
FROM(
SELECT OrderID, Sales,
CASE
WHEN Sales > 50 then 'HIGH'
WHEN Sales < 50 and Sales > 20 THEN 'MEDIUM'
ELSE 'LOW'
END Category
FROM Sales.Orders)t
GROUP BY Category
ORDER BY TotalSales DESC

--Retrieve employee details with gender displayed as full text

SELECT EmployeeID, FirstName, LastName, Gender,
CASE
WHEN Gender = 'M' THEN 'MALE'
WHEN Gender = 'F' THEN 'FEMALE'
ELSE 'Not Available'
END GenderFull
FROM Sales.Employees

--Find the average scores of customers and treat nulls as 0 & provide details like customerID & lastname

SELECT CustomerID, LastName, Score, 
CASE
WHEN Score is NULL Then 0
ELSE Score
END ScoreClean,
AVG(CASE
WHEN Score is NULL Then 0
ELSE Score
END) OVER() AvgCustomerClean,
AVG(Score) over() AvgCustomer
FROM Sales.Customers

--Count how many times each customer has made an order with sales greater than 30

SELECT CustomerID,
SUM(Case
WHEN Sales>30 THEN 1
ELSE 0
END ) TotalOrder
FROM Sales.Orders
GROUP BY CustomerID

--OR 
SELECT CustomerID, COUNT(*) As Count
FROM Sales.Orders
WHERE Sales>30
GROUP BY CustomerID