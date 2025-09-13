/*Task 1*/
WITH EmployeeHierarchy AS
(
    SELECT 
        EmployeeID,
        ManagerID,
        JobTitle,
        0 AS Depth
    FROM Employees
    WHERE ManagerID IS NULL
    
    UNION ALL
    SELECT 
        e.EmployeeID,
        e.ManagerID,
        e.JobTitle,
        eh.Depth + 1
    FROM Employees e
    INNER JOIN EmployeeHierarchy eh
        ON e.ManagerID = eh.EmployeeID
)
SELECT EmployeeID, ManagerID, JobTitle, Depth
FROM EmployeeHierarchy
ORDER BY Depth, EmployeeID;
/*Task 2*/
DECLARE @N INT = 10;

WITH FactorialCTE AS
(
    SELECT 
        1 AS Num,
        CAST(1 AS BIGINT) AS Factorial
    UNION ALL
    SELECT 
        Num + 1,
        CAST((Num + 1) * Factorial AS BIGINT)
    FROM FactorialCTE
    WHERE Num + 1 <= @N
)
SELECT Num, Factorial
FROM FactorialCTE;

/*Task 3*/
DECLARE @N INT = 10;

WITH FibonacciCTE AS
(
    SELECT 
        1 AS n,
        CAST(1 AS BIGINT) AS Fibonacci_Number
    UNION ALL
    SELECT 
        2 AS n,
        CAST(1 AS BIGINT) AS Fibonacci_Number
    UNION ALL
    SELECT 
        n + 1,
        CAST(f1.Fibonacci_Number + f2.Fibonacci_Number AS BIGINT)
    FROM FibonacciCTE f1
    JOIN FibonacciCTE f2
        ON f1.n = f2.n + 1
    WHERE f1.n + 1 <= @N
)
SELECT n, Fibonacci_Number
FROM FibonacciCTE
ORDER BY n;
