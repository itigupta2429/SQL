use MyDatabase

--Comparision Operators
select * from customers
    where country = 'Germany'

select * from customers
    where country != 'Germany'

select * from customers
    where score >= 500

--Logical Operators

select * from customers
    where score > 500 and country='USA'

select * from customers
    where score > 500 OR country='USA'

select * from customers
    where NOT score < 500

select * from customers
    where score BETWEEN 100 and 500

select * from customers
    where country in ('Germany','USA')

select * from customers
    where first_name like '__r%'

