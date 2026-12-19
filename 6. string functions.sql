-- String functions

--Length
SELECT first_name, LEN(first_name) AS name_length
FROM [Parks_and_Recreation].[dbo].[employee_demographics]
ORDER BY 2;

-- Upper
SELECT first_name, UPPER(first_name) AS name_upper
FROM [Parks_and_Recreation].[dbo].[employee_demographics];

-- Trim
SELECT first_name, LEFT(first_name, 4) AS name, 
RIGHT(first_name, 4) AS name2,
SUBSTRING(first_name, 3, 2) AS pos_char,
birth_date,
SUBSTRING(CAST(birth_date AS varchar(10)), 6, 2) AS birth_month
FROM [Parks_and_Recreation].[dbo].[employee_demographics];

--  Replace
SELECT first_name, REPLACE(first_name, 'a', 'z') AS replacement
FROM [Parks_and_Recreation].[dbo].[employee_demographics];

-- LOCATE (CHARINDEX HERE)
SELECT first_name, CHARINDEX('An', first_name) AS position
FROM [Parks_and_Recreation].[dbo].[employee_demographics];

-- CONCAT
SELECT first_name, last_name, CONCAT(first_name,' ', last_name) AS full_name
FROM [Parks_and_Recreation].[dbo].[employee_demographics];