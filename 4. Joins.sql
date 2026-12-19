-- Joins -> allow you to join two or more tables that have the same columns

SELECT *
FROM [Parks_and_Recreation].[dbo].[employee_demographics];

SELECT *
FROM [Parks_and_Recreation].[dbo].[employee_salary];

-- inner join

SELECT *
FROM [Parks_and_Recreation].[dbo].[employee_demographics] AS dem
INNER JOIN [Parks_and_Recreation].[dbo].[employee_salary] AS sal
	ON dem.employee_id 
		= sal.employee_id;

SELECT dem.employee_id, age, occupation
FROM [Parks_and_Recreation].[dbo].[employee_demographics] AS dem
INNER JOIN [Parks_and_Recreation].[dbo].[employee_salary] AS sal
	ON dem.employee_id 
		= sal.employee_id;


-- Outer JOIN

SELECT *
FROM [Parks_and_Recreation].[dbo].[employee_demographics] AS dem
LEFT OUTER JOIN [Parks_and_Recreation].[dbo].[employee_salary] AS sal
	ON dem.employee_id 
		= sal.employee_id;

SELECT *
FROM [Parks_and_Recreation].[dbo].[employee_demographics] AS dem
RIGHT OUTER JOIN [Parks_and_Recreation].[dbo].[employee_salary] AS sal
	ON dem.employee_id 
		= sal.employee_id;

-- SELF JOIN -> Tie a table to itself

SELECT *
FROM [Parks_and_Recreation].[dbo].[employee_salary] AS emp1
JOIN [Parks_and_Recreation].[dbo].[employee_salary] AS emp2
	ON emp1.employee_id + 1 = emp2.employee_id;

SELECT emp1.employee_id AS emp_santa, emp1.first_name AS first_name_santa
, emp1.last_name AS last_name_santa
, emp2.employee_id AS emp_name
, emp2.first_name AS first_name_emp
, emp2.last_name AS last_name_emp
FROM [Parks_and_Recreation].[dbo].[employee_salary] AS emp1
JOIN [Parks_and_Recreation].[dbo].[employee_salary] AS emp2
	ON emp1.employee_id + 1 = emp2.employee_id;

-- Joining multiple tables together

SELECT * 
FROM [Parks_and_Recreation].[dbo].[parks_departments];

SELECT *
FROM [Parks_and_Recreation].[dbo].[employee_demographics] AS dem
INNER JOIN [Parks_and_Recreation].[dbo].[employee_salary] AS sal
	ON dem.employee_id 
		= sal.employee_id
INNER JOIN [Parks_and_Recreation].[dbo].[parks_departments] AS pd
	ON sal.dept_id = pd.department_id;

 

