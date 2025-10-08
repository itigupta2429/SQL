USE SalesDB
--Non Recursive CTE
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

--Recursive CTE
--Generate a sequence of numbers from 1 to 20
WITH Series as (
--Anchor Query
SELECT
1 AS MyNumber
UNION ALL
SELECT
MyNumber+1
FROM Series
WHERE MyNumber<20)
--Main Query
SELECT * 
FROM Series
OPTION(MAXRECURSION 20)

--Show the employee hierarchy by displaying each employee's level within the organization

With CTE_EmpHierarchy AS(
-- Anchor query
SELECT EmployeeID, FirstName, ManagerID, 1 As Level
FROM Sales.Employees
WHERE ManagerID IS NULL
UNION ALL
--Recursive Query
SELECT e.EmployeeID, e.FirstName, e.ManagerID, Level+1
FROM Sales.Employees as e
INNER JOIN CTE_EmpHierarchy ceh
on e.ManagerID=ceh.EmployeeID)
--Main Query
SELECT * from CTE_EmpHierarchy