USE SalesDB

--Find total sales for each product additionally provide details such as orderID 
--And order date

SELECT OrderID,OrderDate,ProductID, 
sum(Sales) OVER(PARTITION BY ProductID) TotalSalesByProduct
from Sales.Orders


--Find total sales for each product and total sales, additionally provide details such as orderID 
--And order date

SELECT OrderID,OrderDate,ProductID, Sales,
sum(Sales) OVER() TotalSales,
sum(Sales) OVER(PARTITION BY ProductID) TotalSalesByProduct
from Sales.Orders

--Find total sales for each combination of product and order status
SELECT OrderID,OrderDate,ProductID, Sales,OrderStatus,
sum(Sales) OVER(PARTITION BY ProductID) TotalSalesByProduct,
sum(Sales) OVER(PARTITION BY ProductID,OrderStatus) SalesByProductAndStatus
from Sales.Orders

--Rank each order based on their sales from highest to lowest, additionally 
--provide orderid and order date
select OrderID, OrderDate,Sales,
RANK() OVER(ORDER BY Sales DESC) RankedSales
FROM Sales.Orders

select OrderID, OrderDate,OrderStatus,Sales,
Sum(Sales) OVER (PARTITION BY OrderStatus ORDER BY OrderDate ROWS BETWEEN CURRENT ROW AND 2 FOLLOWING) TotalSales
FROM Sales.Orders

--Find the total sales for each order status, only for 101 and 102 product

SELECT OrderID, OrderDate,OrderStatus,ProductID,Sales,
Sum(Sales) OVER (PARTITION BY OrderStatus) TotalSales
FROM Sales.Orders
WHERE ProductID IN (101,102)

--Rank the customers based on their total sales

SELECT CustomerID,
Sum(Sales) TotalSales,
RANK() OVER(ORDER BY Sum(Sales) DESC) RankCustomers
FROM Sales.Orders
Group BY CustomerID