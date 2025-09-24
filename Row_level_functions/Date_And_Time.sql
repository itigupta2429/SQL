USE SalesDB

SELECT OrderID, OrderDate,ShipDate,CreationTime,
'2025-08-20' HardCoded,
GETDATE() Today
FROM Sales.Orders

--Date and time functions
SELECT OrderID, OrderDate,ShipDate,CreationTime, 
Year(CreationTime) as YEAR, 
MONTH(CreationTime) as Month, 
DAY(CreationTime) as DAY
FROM Sales.Orders

SELECT OrderID, OrderDate,ShipDate,CreationTime, 
DATEPART(YY,CreationTime) as YEAR, 
DATEPART(MM,CreationTime) as Month, 
DATEPART(DD,CreationTime) as Day, 
DATEPART(HH,CreationTime) as Hour,
DATEPART(QUARTER,CreationTime) as Quater_DP,
DATEPART(WEEK,CreationTime) as Week_dp
FROM Sales.Orders

SELECT OrderID, OrderDate,ShipDate,CreationTime, 
DATENAME(YY,CreationTime) as YEAR, 
DATENAME(MM,CreationTime) as Month, 
DATENAME(WEEKDAY,CreationTime) as Day
FROM Sales.Orders

SELECT OrderID, OrderDate,ShipDate,CreationTime, 
DATETRUNC(YY,CreationTime) as YEAR, 
DATETRUNC(MM,CreationTime) as Month, 
DATETRUNC(WEEK,CreationTime) as Day,
DATETRUNC(MINUTE,CreationTime) as minute
FROM Sales.Orders

SELECT 
DATETRUNC(month,CreationTime) creation,
count(*)
FROM Sales.Orders
GROUP BY DATETRUNC(month,CreationTime)

SELECT CreationTime,
Eomonth(CreationTime) EndofMonth
FROM Sales.Orders

SELECT CreationTime,
Eomonth(CreationTime) EndofMonth,
CAST(DATETRUNC(MONTH,CreationTime)AS date) StartofMonth
FROM Sales.Orders

--How many orders were placed each year
SELECT
YEAR(OrderDate) as YEAR,
COUNT(*)
FROM Sales.Orders 
GROUP BY YEAR(OrderDate)

--How many orders were placed each month
SELECT
DATENAME(MONTH,OrderDate) as MM,
COUNT(*)
FROM Sales.Orders 
GROUP BY DATENAME(MONTH,OrderDate)

--How many orders were placed February
SELECT
MONTH(OrderDate) as MM,
COUNT(*)
FROM Sales.Orders 
WHERE MONTH(OrderDate) = 2
GROUP BY MONTH(OrderDate)

--Date Formatiing

SELECT OrderID,CreationTime,
FORMAT(CreationTime,'dd') dd
FROM Sales.Orders

SELECT OrderID,CreationTime,
FORMAT(CreationTime,'dd') dd,
FORMAT(CreationTime,'ddd') ddd,
FORMAT(CreationTime,'dddd') dddd,
FORMAT(CreationTime,'MM') mm,
FORMAT(CreationTime,'MMM') mmm,
FORMAT(CreationTime,'MMMM') mmmm,
FORMAT(CreationTime,'MM-dd-yyyy') USA_format,
FORMAT(CreationTime,'dd-MM-yyyy') EU_format
FROM Sales.Orders

SELECT CreationTime,
'Day'+ FORMAT(CreationTime,' ddd MMM') + 
' Q' + DATENAME(QUARTER,CreationTime) + ' ' + 
FORMAT(CreationTime,'yyyy hh:mm:ss tt')
as customformat
FROM Sales.Orders

SELECT FORMAT(OrderDate, 'MMM YY') OrderDate,
COUNT(*)
from Sales.Orders
GROUP BY FORMAT(OrderDate, 'MMM YY') 

--Convert function
SELECT 
CONVERT(int, 123) AS [String to Int convert],
CONVERT(VARCHAR, CreationTime,32) AS [USA Std. Style:32],
CONVERT(Date, '2025-08-20') AS [String to Date convert]
from Sales.Orders

--Cast Function
select CAST('123' as int) as [string to int],
CAST(123 as varchar) as [int to string],
CAST('2025-08-20' as datetime2) as [int to string]

--Dateadd
SELECT OrderID,OrderDate,
DATEADD(month,3,OrderDate) As Threemonthslater,
DATEADD(DAY,-2,OrderDate) As Twodaysbefore
FROM Sales.Orders

--Datediff
--calculate the age of employees
select BirthDate ,
GETDATE() Today,
DATEDIFF(YEAR,BirthDate,GETDATE()) Age
from Sales.Employees

--Avg shipping duration in days for each month
select month(OrderDate) as OrderDate,
AVG(DATEDIFF(DAY,OrderDate,ShipDate)) as AVGship
from Sales.Orders
GROUP BY month(OrderDate)

--find the number of days between each order and the previous order
SELECT OrderID, OrderDate currentorderdate,
LAG(OrderDate) OVER (ORDER by OrderDate) previousorderdate,
DATEDIFF(day,LAG(OrderDate) OVER (ORDER by OrderDate),OrderDate) numberofdays
from Sales.Orders

--Isdate 
select ISDATE('123') Datecheck1,
ISDATE('2025-08-20') Datecheck2,
ISDATE('20-08-2025') Datecheck3,
ISDATE('2025') Datecheck4,
ISDATE('08') Datecheck5
