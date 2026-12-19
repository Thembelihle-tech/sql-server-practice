-- Unions

SELECT *
FROM [Parks_and_Recreation].[dbo].[employee_demographics];

SELECT * 
FROM [Parks_and_Recreation].[dbo].[employee_salary];

/* use CAST when you need to change a value's data type. Combining different types in UNION
   like (age (int) with first_name (varchar) */

SELECT CAST(age AS VARCHAR(50)) AS age, gender 
FROM [Parks_and_Recreation].[dbo].[employee_demographics]
UNION
SELECT first_name, last_name
FROM [Parks_and_Recreation].[dbo].[employee_salary];

-- output is BAD DATA, because you can't combine age with gender.

SELECT first_name, last_name 
FROM [Parks_and_Recreation].[dbo].[employee_demographics]
UNION ALL 
SELECT first_name, last_name
FROM [Parks_and_Recreation].[dbo].[employee_salary];

--USE CASE

SELECT first_name, last_name, 'Old Male' AS label 
FROM [Parks_and_Recreation].[dbo].[employee_demographics]
WHERE age > 40 AND gender = 'Male'
UNION
SELECT first_name, last_name, 'Old Female' AS label 
FROM [Parks_and_Recreation].[dbo].[employee_demographics]
WHERE age > 40 AND gender = 'Female'
UNION
SELECT first_name, last_name, 'Highly paid emp' AS label
FROM [Parks_and_Recreation].[dbo].[employee_salary]
WHERE salary > 70000
ORDER BY first_name, last_name;