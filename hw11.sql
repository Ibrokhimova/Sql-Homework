CREATE TABLE #EmployeeTransfers (
    EmployeeID INT,
    Name NVARCHAR(50),
    Department NVARCHAR(50),
    Salary INT
);
INSERT INTO #EmployeeTransfers (EmployeeID, Name, Department, Salary)
SELECT 
    EmployeeID,
    Name,
    CASE 
        WHEN Department = 'HR' THEN 'IT'
        WHEN Department = 'IT' THEN 'Sales'
        WHEN Department = 'Sales' THEN 'HR'
        ELSE Department
    END AS Department,
    Salary
FROM Employees;
SELECT * FROM #EmployeeTransfers;
DECLARE @MissingOrders TABLE (
    OrderID INT,
    CustomerName NVARCHAR(50),
    Product NVARCHAR(50),
    Quantity INT
);

INSERT INTO @MissingOrders (OrderID, CustomerName, Product, Quantity)
SELECT o1.OrderID, o1.CustomerName, o1.Product, o1.Quantity
FROM Orders_DB1 o1
LEFT JOIN Orders_DB2 o2
    ON o1.OrderID = o2.OrderID
WHERE o2.OrderID IS NULL;
SELECT * FROM @MissingOrders;

CREATE VIEW vw_MonthlyWorkSummary AS
SELECT 
    w.EmployeeID,
    w.EmployeeName,
    w.Department,
    SUM(w.HoursWorked) OVER (PARTITION BY w.EmployeeID) AS TotalHoursWorked,
    SUM(w.HoursWorked) OVER (PARTITION BY w.Department) AS TotalHoursDepartment,
    AVG(w.HoursWorked) OVER (PARTITION BY w.Department) AS AvgHoursDepartment
FROM WorkLog w;
SELECT * FROM vw_MonthlyWorkSummary;

