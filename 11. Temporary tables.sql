-- Temporary tables 

CREATE TABLE #temp_table
(
first_name varchar(50),
last_name varchar(50),
favourite_movie varchar(100)
);

INSERT INTO #temp_table
VALUES (
'Alex', 'Mann', 'Avengers: Infinity War'
); 


SELECT *
FROM #temp_table;

SELECT *
FROM [Parks_and_Recreation].[dbo].[employee_salary];


SELECT *
INTO #salary_over_50k
FROM [Parks_and_Recreation].[dbo].[employee_salary]
WHERE salary >= 50000;

SELECT *
FROM #salary_over_50k;