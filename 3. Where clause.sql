SELECT *
FROM [Parks_and_Recreation].[dbo].[employee_salary];

-- WHERE CLAUSE

SELECT *
FROM employee_salary
WHERE first_name = 'Leslie';

SELECT *
FROM employee_salary
WHERE salary > 50000;

SELECT * 
FROM employee_demographics
WHERE gender != 'Female'

-- Logical operator

AND birth_date > '1985-01-01'

OR age >= 30;

SELECT * 
FROM employee_demographics
WHERE (first_name = 'Leslie' AND age = 44) OR age > 55;


-- LIKE statement
--% and _

SELECT *
FROM employee_demographics
WHERE first_name LIKE 'Jer%';

SELECT *
FROM employee_demographics
WHERE first_name LIKE 'a__'; 

SELECT *
FROM employee_demographics
WHERE first_name LIKE 'a___%';

SELECT *
FROM employee_demographics
WHERE birth_date LIKE '1980%';