-- CTEs -> common table extraction

SELECT *
FROM [Parks_and_Recreation].[dbo].[employee_demographics];

SELECT *
FROM [Parks_and_Recreation].[dbo].[employee_salary];

-- CTE
WITH CTE_Example AS
(
-- Subquery
SELECT gender, AVG(salary) AS avg_sal, MAX(salary) AS max_sal, MIN(salary) AS min_sal, COUNT(salary) AS count_sal
FROM [Parks_and_Recreation].[dbo].[employee_demographics] AS dem
JOIN [Parks_and_Recreation].[dbo].[employee_salary] AS sal
	ON dem.employee_id = sal.employee_id
GROUP BY gender
)
SELECT AVG(avg_sal) 
FROM CTE_Example;


WITH CTE_Example AS 
(
SELECT employee_id, gender, birth_date
FROM [Parks_and_Recreation].[dbo].[employee_demographics] AS dem
WHERE birth_date > '1985-01-01'
),
CTE_Example2 AS
(
SELECT employee_id, salary
FROM  [Parks_and_Recreation].[dbo].[employee_salary] AS sal
WHERE salary > 50000
)
SELECT *
FROM CTE_Example
JOIN CTE_Example2
	ON CTE_Example.employee_id = CTE_Example2.employee_id;

