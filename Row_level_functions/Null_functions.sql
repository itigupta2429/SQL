Use SalesDB

--Coalesce function
Select CustomerID, 
Score,
AVG(Score) OVER () AvgScores,
AVG(Coalesce(score,0)) over() AvgScores2
from Sales.Customers

--Display full name of customers in a single field by merging first and last name 
--and add 10 bonus points to each customers score

SELECT FirstName, LastName, Score,
coalesce(LastName, ' ') Lastname2,
FirstName+ ' ' + coalesce(LastName, '') as Fullname,
coalesce(Score, 0) + 10 as score2
from Sales.Customers

--Sort the customers from lowest to highest scores, with nulls in the last
SELECT CustomerID, Score,
case when Score is null then 1 else 0 end flag
from Sales.Customers
ORDER BY CASE WHEN Score IS NULL THEN 1 ELSE 0 END, Score 

--FIND THE SALES PRICE FOR EACH ORDER BY DIVIDING THE SALES BU THE QUANTITY
SELECT OrderID, Sales, Quantity,
Sales/NULLIF(Quantity,0) AS PRICE
FROM SALES.Orders

--IDENTIFY THE CUSTOMERS WHO HAS NO SCORES
SELECT * 
FROM Sales.Customers
WHERE Score IS NULL

--IDENTIFY THE CUSTOMERS WHO HAS  SCORES
SELECT * 
FROM Sales.Customers
WHERE Score IS NOT NULL

--LIST ALL DETAILS  FOR CUSTOMERS WHO HAVE NOT PLACED ANY ORDERS
SELECT C.*, O.OrderID
FROM Sales.Customers AS C 
LEFT JOIN Sales.Orders AS O
ON C.CustomerID= O.CustomerID 
WHERE  O.CustomerID IS NULL

