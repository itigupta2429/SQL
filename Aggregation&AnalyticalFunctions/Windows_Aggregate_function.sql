
--Find the total number of orders 
--Find total number of orders for each customer
--additionally provide details such as orderid and order date

select OrderID,OrderDate,CustomerID,
COUNT(*) OVER() TotalOrders,
COUNT(*) OVER(PARTITION BY CustomerID) OrdersbyCustomers 
from Sales.Orders

--Find the total number of Customers 
--additionally provide all customers details
--FInd total number of scores
select *,
COUNT(*) OVER() TotalCustomers,
COUNT(Score) OVER() TotalScore
from Sales.Customers

--Check whether the table 'orders' contains any duplicate rows

select OrderID,
COUNT(*) OVER(PARTITION BY OrderID) CheckPK
from Sales.Orders

SELECT * 
FROM(
    select OrderID,
    COUNT(*) OVER(PARTITION BY OrderID) CheckPK
    from Sales.OrdersArchive) t WHERE CheckPK>1

--Find the total sales across all orders and the total sales for each product. Also, provide orderid and order date

SELECT OrderID, OrderDate, ProductID,Sales, 
sum(Sales) over (PARTITION BY ProductID) TotalSalesPerProduct,
sum(Sales) OVER () TotalSales
From Sales.Orders 

--Find the percentage contribution of each product's sales to the total sales
SELECT OrderID, ProductID,Sales, 
sum(Sales) OVER () TotalSales,
ROUND(CAST(Sales as float) / sum(Sales) OVER () * 100,2) PercentOfTotal
From Sales.Orders 

--Find avg sales across all orders and the avg sales for each product. Also, provide orderID and orderDate

SELECT OrderID, OrderDate, ProductID, Sales,
AVG(Sales) over() AS AvgSales,
AVG(Sales) over(PARTITION BY ProductID) AS AvgSalesProduct
FROM Sales.Orders

--Find the avg scores of customers and provide details like customerID and last name

SELECT CustomerID,LastName,Score,
COALESCE(Score,0) CustomerScore,
AVG(COALESCE(Score,0)) OVER() AvgScore
FROM Sales.Customers

--FInd all orders where sales are higher than average sales across all orders
SELECT * 
FROM (
SELECT OrderID,ProductID,Sales,
AVG(Sales) OVER () AvgSales
FROM Sales.Orders) t
WHERE Sales > AvgSales

--Find the highest and the lowest sales across all orders and the highest and the lowest sales for each product. 
--Provide details like order id and order date

SELECT OrderID, OrderDate, ProductID,Sales,
min(Sales) over() MinSales,
max(Sales) over() MaxSales,
min(Sales) over(PARTITION BY ProductID) MinSalesByProduct,
MAX(Sales) over(PARTITION BY ProductID) MaxSalesByProduct
FROM Sales.Orders

--Show the employees who have the highest salaries

SELECT *
FROM
(SELECT * ,
max(Salary) over() HighestSalary
from Sales.Employees)t WHERE Salary=HighestSalary

--Find the deviation of each sales from the min and max sales amount

SELECT ProductID,Sales,
MIN(Sales) OVER() MinSales,
MAX(Sales) OVER() MaxSales,
Sales - MIN(Sales) OVER() MinDeviationSales,
MAX(Sales) OVER() - Sales MaxDeviationSales
FROM Sales.Orders

--Calculate the moving avg of sales for each product over time

SELECT OrderID,ProductID,OrderDate, Sales,
AVG(Sales) OVER(PARTITION BY ProductID) AvgByProduct,
AVG(Sales) OVER(PARTITION BY ProductID ORDER BY OrderDate) MovingAvg
FROM Sales.Orders

--Calculate the moving average of sales for each product over time, including only the next order

SELECT OrderID,ProductID,OrderDate, Sales,
AVG(Sales) OVER(PARTITION BY ProductID) AvgByProduct,
AVG(Sales) OVER(PARTITION BY ProductID ORDER BY OrderDate) MovingAvg,
AVG(Sales) OVER(PARTITION BY ProductID ORDER BY OrderDate ROWS BETWEEN CURRENT ROW AND 1 FOLLOWING) RollingAvg
FROM Sales.Orders