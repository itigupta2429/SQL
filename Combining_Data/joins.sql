USE MyDatabase

--No Join
select * from customers;
select * from orders;

--Inner Join
SELECT c.id,
    c.first_name,
    o.order_date,
    o.sales 
FROM customers AS c
INNER JOIN orders AS o
ON c.id = o.customer_id

SELECT c.id,
    c.first_name,
    o.order_date,
    o.sales 
FROM customers AS c
LEFT JOIN orders AS o
ON c.id = o.customer_id

SELECT c.id,
    c.first_name,
    o.order_date,
    o.sales 
FROM customers AS c
RIGHT JOIN orders AS o
ON c.id = o.customer_id

SELECT c.id,
    c.first_name,
    o.order_date,
    o.sales 
FROM customers AS c
FULL JOIN orders AS o
ON c.id = o.customer_id

--Left Anti join
SELECT c.id,
    c.first_name,
    o.order_date,
    o.sales 
FROM customers AS c
LEFT JOIN orders AS o
ON c.id = o.customer_id
where o.customer_id is NULL

--Right Anti join
SELECT *
FROM customers AS c
RIGHT JOIN orders AS o
ON c.id = o.customer_id
where c.id is NULL

SELECT *
FROM orders AS o
LEFT JOIN customers AS c
ON c.id = o.customer_id
where c.id IS NULL

--Full Anti join
SELECT *
FROM customers AS c
FULL JOIN orders AS o
ON c.id = o.customer_id
where o.customer_id is NULL OR c.id IS NULL

--Cross Join
SELECT *
FROM customers AS c
CROSS JOIN orders AS o
