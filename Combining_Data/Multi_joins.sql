--Multi joins
USE SalesDB
SELECT * FROM Sales.Orders;
SELECT * FROM Sales.Customers;
SELECT * FROM Sales.Employees;
SELECT * FROM Sales.Products

SELECT o.OrderID, c.FirstName,C.LastName, p.Product, o.Sales,p.Price,e.FirstName AS SalesPerson
FROM Sales.Orders as O
LEFT JOIN Sales.Customers as c
ON o.CustomerID = c.CustomerID
LEFT JOIN Sales.Products as p
ON o.ProductID = p.ProductID
LEFT JOIN Sales.Employees as e
ON  o.SalesPersonID = e.EmployeeID
