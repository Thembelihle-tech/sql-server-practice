SELECT gender, AVG(salary) AS avg_salary
FROM [Parks_and_Recreation].[dbo].[employee_demographics] AS dem
JOIN [Parks_and_Recreation].[dbo].[employee_salary] AS sal
	ON dem.employee_id = sal.employee_id
GROUP BY gender;

-- Window functions

SELECT gender, AVG(salary) OVER(PARTITION BY gender) AS avg_salary 
FROM [Parks_and_Recreation].[dbo].[employee_demographics] AS dem
JOIN [Parks_and_Recreation].[dbo].[employee_salary] AS sal
	ON dem.employee_id = sal.employee_id;

SELECT dem.first_name, dem.Last_name, gender, AVG(salary) OVER(PARTITION BY gender) AS avg_salary 
FROM [Parks_and_Recreation].[dbo].[employee_demographics] AS dem
JOIN [Parks_and_Recreation].[dbo].[employee_salary] AS sal
	ON dem.employee_id = sal.employee_id;


--Rolling total
SELECT dem.first_name, dem.Last_name, gender, salary,
SUM(salary) OVER(PARTITION BY gender ORDER BY dem.employee_id) AS rolling_total 
FROM [Parks_and_Recreation].[dbo].[employee_demographics] AS dem
JOIN [Parks_and_Recreation].[dbo].[employee_salary] AS sal
	ON dem.employee_id = sal.employee_id;



SELECT dem.employee_id, dem.first_name, dem.Last_name, gender, salary,
ROW_NUMBER() OVER(PARTITION BY gender ORDER BY salary DESC) AS row_num,
RANK() OVER(PARTITION BY gender ORDER BY salary DESC) AS rank_num,
DENSE_RANK() OVER(PARTITION BY gender ORDER BY salary DESC) AS dense_rank_num
FROM [Parks_and_Recreation].[dbo].[employee_demographics] AS dem
JOIN [Parks_and_Recreation].[dbo].[employee_salary] AS sal
	ON dem.employee_id = sal.employee_id;
