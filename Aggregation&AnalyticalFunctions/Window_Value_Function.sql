USE SalesDB

--Time Series analysis
--Analyse month over month performance by finding the percentage change in sales between current & previous month

SELECT *,  CurrentMonthSales-PreviousMonthSales as MOM_Change,
ROUND(CAST((CurrentMonthSales-PreviousMonthSales)AS FLOAT)/PreviousMonthSales *100,2)AS MOM_Perct
FROM
(SELECT MONTH(OrderDate) OrderMonth,
SUM(Sales) CurrentMonthSales,
LAG(sum(Sales)) OVER(ORDER BY MONTH(OrderDate)) PreviousMonthSales
FROM Sales.Orders
GROUP BY MONTH(OrderDate))t

--Customer retention analysis
--Analyse customer loyalty by ranking customers based on the average number of days between orders

SELECT CustomerID, Avg(DaysUntilNextOrder) AvgDays,
RANk() OVER(ORDER BY COALESCE (Avg(DaysUntilNextOrder),99999)) RankAvg
FROM
(SELECT OrderID, CustomerID,OrderDate CurrentOrder,
LEAD(OrderDate) OVER(PARTITION BY CustomerID ORDER BY OrderDate) NextOrder,
DATEDIFF(day,OrderDate,LEAD(OrderDate) OVER(PARTITION BY CustomerID ORDER BY OrderDate)) DaysUntilNextOrder
FROM Sales.Orders)t
GROUP BY CustomerID

--Find the lowest and highest sales for each product

SELECT OrderID, ProductID, Sales,
FIRST_VALUE(Sales) OVER(PARTITION BY ProductID ORDER BY Sales) LowestSales,
Last_VALUE(Sales) OVER(PARTITION BY ProductID ORDER BY Sales Rows between Current ROw and Unbounded Following) HighestSales,
FIRST_VALUE(Sales) OVER(PARTITION BY ProductID ORDER BY Sales DESC) HighestSales2
FROM Sales.Orders