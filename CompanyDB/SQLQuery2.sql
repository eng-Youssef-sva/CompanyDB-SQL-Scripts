CREATE DATABASE CompanyDB;
GO

USE CompanyDB;
GO

CREATE SCHEMA Sales;
GO

CREATE TABLE Sales.employees
(
    id INT  identity(1,1),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    salary DECIMAL(9,2)
);
ALTER TABLE [Sales].[employees]
ADD hire_date DATE;
INSERT INTO [Sales].[employees] ( first_name, last_name, salary, hire_date)
SELECT  first_name, last_name, salary, hire_date
FROM [dbo].[MOCK_DATA];
SELECT *FROM [Sales].[employees]
SELECT first_name, last_name FROM [Sales].[employees]
SELECT first_name+'  '+ last_name FULL_NAME FROM [Sales].[employees]
SELECT AVG (salary) FROM[Sales].[employees] ;
SELECT *
FROM [Sales].[employees]
WHERE salary > 50000;
SELECT *
FROM [Sales].[employees]
WHERE YEAR (hire_date) = 2020

SELECT *
FROM [Sales].[employees]
WHERE last_name LIKE 'S%';

SELECT TOP 10 (salary)
FROM [Sales].[employees] ORDER BY salary DESC;

SELECT *
FROM [Sales].[employees]
WHERE salary NOT BETWEEN 4000 AND 6000;

SELECT *
FROM [Sales].[employees]
WHERE first_name LIKE '%MAN%' OR last_name LIKE '%MAN%';

SELECT *
FROM [Sales].[employees]
WHERE hire_date is Null ;
SELECT *
FROM [Sales].[employees]
WHERE salary IN (40000, 45000, 50000);


SELECT *
FROM [Sales].[employees]
WHERE hire_date  BETWEEN  '2020-01-01' and '2021-01-01';

SELECT  (salary)
FROM [Sales].[employees] ORDER BY salary DESC;

SELECT  (last_name)
FROM [Sales].[employees] ORDER BY last_name DESC;

SELECT *
FROM [Sales].[employees]
WHERE YEAR (hire_date) = 2020 or salary <5500;

SELECT *
FROM [Sales].[employees]
WHERE first_name LIKE '%john%' OR first_name  LIKE '%jane%';
----------QUS
SELECT *
FROM [Sales].[employees]
WHERE hire_date = '2022-01-01' OR salary >= 5500;

SELECT *
FROM [Sales].[employees]
WHERE salary > (SELECT AVG(salary) FROM [Sales].[employees]);


SELECT*
FROM [Sales].[employees]
ORDER BY salary ASC OFFSET 2 ROWS FETCH NEXT 7 ROWS ONLY;;

SELECT *
FROM [Sales].[employees]
WHERE hire_date >= '2021-01-01' ;



SELECT *
FROM [Sales].[employees]
ORDER BY first_name, last_name ASC;


SELECT *
FROM [Sales].[employees]
WHERE last_name LIKE 'A' or salary >5000;

SELECT *
FROM [Sales].[employees]
WHERE salary IS NOT NULL;

SELECT *
FROM [Sales].[employees]
WHERE last_name LIKE 'E' AND last_name LIKE 'I' AND first_name LIKE 'E' AND first_name LIKE 'I' or salary >4500;



