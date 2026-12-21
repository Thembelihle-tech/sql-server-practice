-- Stored procedures

USE Parks_and_RECREATION;
GO

CREATE OR ALTER PROCEDURE large_salaries
AS
SELECT *
FROM employee_salary
WHERE salary >= 50000;
GO 

EXEC large_salaries;

--2.

USE Parks_and_RECREATION;
GO

CREATE OR ALTER PROCEDURE large_salaries2
AS
BEGIN
	SELECT *
	FROM employee_salary
	WHERE salary >= 50000;

	SELECT *
	FROM employee_salary
	WHERE salary >= 10000;
END;
GO

EXEC large_salaries2;