-- Sub queries 

SELECT *
FROM [Parks_and_Recreation].[dbo].[employee_demographics]
WHERE employee_id IN ( 
	SELECT employee_id
	FROM [Parks_and_Recreation].[dbo].[employee_salary]
	WHERE dept_id = 1
);

SELECT first_name, salary, (
	SELECT AVG(salary) 
	FROM  [Parks_and_Recreation].[dbo].[employee_salary]
) AS avg_salary
FROM [Parks_and_Recreation].[dbo].[employee_salary]
;

SELECT gender, AVG(age), MAX(age), MIN(age), COUNT(age)
FROM [Parks_and_Recreation].[dbo].[employee_demographics]
GROUP BY gender;

SELECT gender, AVG(max_age) AS avg_max_age
FROM (
	SELECT gender, 
	AVG(age) AS avg_age, 
	MAX(age) AS max_age, 
	MIN(age) AS min_age, 
	COUNT(age) AS count_age
	FROM [Parks_and_Recreation].[dbo].[employee_demographics]
	GROUP BY gender) AS Agg_table
GROUP BY gender;


SELECT *
FROM [Parks_and_Recreation].[dbo].[parks_departments];