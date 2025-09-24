USE SalesDB
SELECT * From Sales.Customers
SELECT * FROM Sales.Employees
--Union
--Return Unique rows only
SELECT FirstName, LastName 
FROM Sales.Customers
UNION
SELECT FirstName, LastName 
FROM Sales.Employees

--Return all rows including duplicates
SELECT FirstName, LastName 
FROM Sales.Customers
UNION ALL
SELECT FirstName, LastName 
FROM Sales.Employees

--Except- Returns all distinct rows from the first query that are not found in the second query

SELECT FirstName, LastName 
FROM Sales.Employees
EXCEPT
SELECT FirstName, LastName 
FROM Sales.Customers

--Intersect
SELECT FirstName, LastName 
FROM Sales.Employees
INTERSECT
SELECT FirstName, LastName 
FROM Sales.Customers

--Combine Orders and OrdersArchive table
SELECT 'orders' As SourceTable,
[OrderID]
      ,[ProductID]
      ,[CustomerID]
      ,[SalesPersonID]
      ,[OrderDate]
      ,[ShipDate]
      ,[OrderStatus]
      ,[ShipAddress]
      ,[BillAddress]
      ,[Quantity]
      ,[Sales]
      ,[CreationTime]
      from Sales.Orders
UNION 
SELECT 'OrdersArchive' As SourceTable,
[OrderID]
      ,[ProductID]
      ,[CustomerID]
      ,[SalesPersonID]
      ,[OrderDate]
      ,[ShipDate]
      ,[OrderStatus]
      ,[ShipAddress]
      ,[BillAddress]
      ,[Quantity]
      ,[Sales]
      ,[CreationTime]
from Sales.OrdersArchive
ORDER BY OrderID

