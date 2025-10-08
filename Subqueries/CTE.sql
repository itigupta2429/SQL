USE SalesDB

--Step1: Find total sales per customer
WITH CTE_TotalSales AS
(SELECT CustomerID, SUM(Sales) TotalSales
From Sales.Orders
GROUP BY CustomerID)
--Step2: Find the last order date for each customer
, CTE_LastOrder AS(
    SELECT CustomerID, MAX(OrderDate) LastOrder
    From Sales.Orders
    GROUP BY CustomerID
)
--Step3: Rank the customers based on total sales per customer
, CTE_Customer_Rank As (
SELECT CustomerID,TotalSales,
RANK() OVER(order by TotalSales DESC) CustomerRank
FROM CTE_TotalSales 
)
--Segment customers based on their total sales
, CTE_CutomerSegments AS(
    SELECT TotalSales,CustomerID,
    CASE WHEN TotalSales > 100 Then 'High'
    WHEN TotalSales >80 Then 'Medium'
    ELSE 'low'
    END CustmoerSegments
    FROM CTE_TotalSales
)
--Main Query
SELECT c.CustomerID, c.FirstName, c.LastName, cts.TotalSales, clo.LastOrder,ccr.CustomerRank, ccs.CustmoerSegments
FROM Sales.Customers c
LEFT JOIN CTE_TotalSales cts 
ON cts.CustomerID = c.CustomerID
LEFT JOIN CTE_LastOrder clo
ON clo.CustomerID=c.CustomerID
LEFT JOIN CTE_Customer_Rank ccr
ON ccr.CustomerID=c.CustomerID
LEFT JOIN CTE_CutomerSegments ccs
ON ccs.CustomerID=c.CustomerID
