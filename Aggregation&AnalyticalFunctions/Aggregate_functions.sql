USE MyDatabase

SELECT customer_id ,COUNT(*) AS TotalNumberOrders,
SUM(Sales) TotalSales,
AVG(Sales) AvgSales,
MAX(Sales) HighestSales,
MIN(Sales) LowestSales
From orders
GROUP BY customer_id


SELECT country, COUNT(*) AS TotalNumberOrders,
SUM(score) TotalSales,
AVG(score) AvgSales,
MAX(score) HighestSales,
MIN(score) LowestSales
From customers
GROUP BY country

