CREATE TABLE Sales.EmployeeLogs (
	LogID INT IDENTITY(1,1) PRIMARY KEY,
	EmpID INT,
	LogMessage VARCHAR(255),
	LogDate DATE
);

CREATE TRIGGER EmployeeLogTriggers ON Sales.Employees
AFTER INSERT
AS
BEGIN
	INSERT INTO Sales.EmployeeLogs(EmpID, LogMessage, LogDate)
	SELECT
		EmployeeID,
		'New Employee Added: ' + CAST(EmployeeID AS varchar),
		GETDATE()
	FROM
		INSERTED
END



INSERT INTO Sales.Employees VALUES (
	200, 'ALI', 'AHMED', 'IT', '01/02/2020', 'M', 20000, 200
);


SELECT * FROM Sales.EmployeeLogs;

