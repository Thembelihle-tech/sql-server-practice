-- Case statements

SELECT first_name, last_name,age,
CASE
	WHEN age <= 30 THEN 'Young' 
	WHEN age BETWEEN 31 AND 50 THEN 'Old'
	WHEN age >= 50 THEN 'Too old'
END AS age_group
FROM [Parks_and_Recreation].[dbo].[employee_demographics];


-- Pay Increase and Bonus:
-- < 50000 = 5%
-- > 50000 = 7%
-- Office Manager = 10% bonus
-- Finace dept = 11%

SELECT first_name, last_name,salary, occupation,
CASE 
	WHEN salary < 50000 THEN salary * 1.05
	WHEN salary > 50000 THEN salary * 1.07
END AS new_salary,
CASE
	WHEN occupation = 'Office Manager' THEN salary * 0.10
END AS occ_bonus,
CASE
	WHEN dept_id = 6 THEN salary * 0.11
END AS dept_bonus
FROM [Parks_and_Recreation].[dbo].[employee_salary];

