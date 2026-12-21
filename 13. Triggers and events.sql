-- Triggers and events

SELECT *
FROM employee_demographics;

SELECT *
FROM employee_salary;

-- Trigger
GO
CREATE TRIGGER employee_insert
	ON employee_salary
	AFTER INSERT
AS
BEGIN
	SET NOCOUNT ON;

	INSERT INTO employee_demographics (employee_id, first_name, last_name)
	SELECT employee_id, first_name, last_name
	FROM inserted;
END;
GO

INSERT INTO employee_salary (employee_id, first_name, last_name, 
	occupation, salary, dept_id)
VALUES (13, 'Jean-Ralphio', 'Saperstein', 'Entertainment 720 CEO', 1000000, NULL);

--EVENTS
SELECT *
FROM employee_demographics;

WHILE 1 = 1
BEGIN 
	DELETE FROM employee_demographics 
	WHERE age >= 60;
	WAITFOR DELAY '00:00:30';
END;

