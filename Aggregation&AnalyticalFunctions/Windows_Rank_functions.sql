USE SalesDB

--Rank the orders based on their sales from highest to lowest

SELECT OrderID, ProductID,Sales,
ROW_NUMBER() OVER(ORDER BY Sales DESC) RankSales
FROM Sales.Orders

SELECT OrderID, ProductID,Sales,
ROW_NUMBER() OVER(ORDER BY Sales DESC) RankSalesRow,
RANK() OVER(ORDER BY Sales DESC) RankSales
FROM Sales.Orders

SELECT OrderID, ProductID,Sales,
ROW_NUMBER() OVER(ORDER BY Sales DESC) RankSalesRow,
RANK() OVER(ORDER BY Sales DESC) RankSales,
DENSE_RANK() OVER(ORDER BY Sales DESC) DenseRankSales
FROM Sales.Orders

--Find the top highest sales for each product
--Top n analysis
SELECT *
FROM(
SELECT OrderID, ProductID,Sales,
ROW_NUMBER() OVER(PARTITION BY ProductID ORDER BY Sales DESC) RankSalesByProduct
FROM Sales.Orders)t WHERE RankSalesByProduct=1

--Find the lowest 2 customers based on their total sales
--bottom n analysis

SELECT * FROM(
SELECT CustomerID,SUM(Sales) TotalSales,
ROW_NUMBER() OVER(ORDER BY SUM(Sales)) RankCustomer
FROM Sales.Orders
GROUP BY CustomerID)t WHERE RankCustomer<=2

--IDentify duplicate rows in order archive and return clean results without any duplicates

SELECT * 
FROM(
SELECT 
ROW_NUMBER() over(PARTITION BY OrderID ORDER BY CreationTime DESC) rn,
*
FROM Sales.OrdersArchive)t WHERE rn=1

SELECT OrderID, Sales,
NTILE(1) OVER(ORDER BY Sales DESC) OneBucket,
NTILE(2) OVER(ORDER BY Sales DESC) TwoBucket
FROM Sales.Orders

--Segment all orders into 3 categories: High, medium and low sales

SELECT *, CASE When Bucket =1 then 'High'
When Bucket =2 then 'Medium'
When Bucket =3 then 'Low' 
End SalesSegmentation
FROM
(SELECT OrderID, Sales,
NTILE(3) OVER(ORDER BY Sales DESC) Bucket
FROM Sales.Orders) t

--Find the product that falls within the highest 40% of the prices

SELECT *
from(
SELECT product, price,
Cume_dist() over(Order BY price DESC) DistRank
FROM Sales.Products)t WHERE DistRank <=0.4