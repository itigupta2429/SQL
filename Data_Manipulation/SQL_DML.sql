-- Insert Data Manually
use MyDatabase
INSERT INTO customers (id, first_name,country,score)
VALUES
    (6,'Anna','USA',NULL),
    (7,'Sam',NULL,100)

INSERT INTO customers
VALUES
    (8,'Andreas','Germany',NULL)

INSERT INTO customers (id, first_name)
VALUES
    (9,'Sarah')

SELECT * FROM customers


-- Insert Data from customers table to persons
INSERT INTO PERSONS(ID,PERSON_NAME,BIRTH_DATE,EMAIL)
SELECT 
id,
first_name,
NULL,
'Unknown'
from customers

SELECT * FROM PERSONS

--Update the content
UPDATE customers
SET score=0
WHERE id=6

SELECT * FROM customers

UPDATE customers
SET score=0, 
    country='UK'
WHERE id=9

UPDATE customers
SET score=0
WHERE score IS NULL

--DELETE ROWS
DELETE FROM customers
WHERE id > 5

--DELETE ALL THE CONTENTS OF THE TABLE
TRUNCATE TABLE PERSONS