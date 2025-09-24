--String Functions
USE MyDatabase

--Concatenate
SELECT first_name,country, CONCAT(first_name,'_',country) AS name_country
from customers

--Upper & Lower Case converstion
SELECT first_name,country, LOWER(first_name) AS FirstName_lower, UPPER(first_name) AS FirstName_Upper
from customers 

--Trim - Removes leading and trailing characters
SELECT first_name
from customers
where first_name != TRIM(first_name)

SELECT first_name, LEN(first_name) len_name,
LEN(TRIM(first_name)) len_trim_name, 
LEN(first_name)-LEN(TRIM(first_name)) flag
from customers

--Replace
select 'report.txt' as old_filename,
REPLACE('report.txt','txt','csv') as new_filename

--Len
SELECT first_name, len(first_name) as len_firstname
from customers

--Left function: Extracts specific number of char from the left
SELECT first_name, LEFT(trim(first_name),2)
from customers

--Right function: Extracts specific number of char from the end
SELECT first_name, RIGHT(first_name,2)
from customers

--Substring: Extracts part of the string at a specified position
SELECT first_name, SUBSTRING(trim(first_name),2,LEN(first_name)) AS subname
from customers