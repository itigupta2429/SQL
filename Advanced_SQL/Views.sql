USE SalesDB

--Find running total of each month
WITH CTE_MonthlySummary AS (
SELECT DATETRUNC(MONTH, OrderDate) OrderMonth, Sum(Sales) TotalSales,
COUNT(OrderID) TotalOrders,
Sum(Quantity) TotalQuantity
FROM Sales.Orders
GROUP BY DATETRUNC(MONTH, OrderDate)
)
SELECT OrderMonth, TotalSales,TotalOrders,TotalQuantity, Sum(TotalSales) OVER(ORDER BY OrderMonth) AS RunningTOtal
FROM CTE_MonthlySummary

--Create a View
CREATE VIEW Sales.V_Monthly_Summary AS 
(
SELECT 
DATETRUNC(MONTH, OrderDate) OrderMonth, 
Sum(Sales) TotalSales,
COUNT(OrderID) TotalOrders,
Sum(Quantity) TotalQuantity
FROM Sales.Orders
GROUP BY DATETRUNC(MONTH, OrderDate)
)

SELECT * 
FROM Sales.V_Monthly_Summary

--Drop a View
DROP VIEW V_Monthly_Summary

--update logic of view
DROP VIEW Sales.V_Monthly_Summary

CREATE VIEW Sales.V_Monthly_Summary AS 
(
SELECT 
DATETRUNC(MONTH, OrderDate) OrderMonth, 
Sum(Sales) TotalSales,
COUNT(OrderID) TotalOrders
FROM Sales.Orders
GROUP BY DATETRUNC(MONTH, OrderDate)
)

