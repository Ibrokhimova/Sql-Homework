Employees:
    EmployeeID    INT
    Name          VARCHAR(50)
    Department    VARCHAR(50)
    Salary        DECIMAL(10,2)
    HireDate      DATE
/*Task 1 */
SELECT *,
       RANK() OVER (ORDER BY Salary DESC) AS SalaryRank
FROM Employees;
/* Task 2*/
SELECT *,
       DENSE_RANK() OVER (ORDER BY Salary DESC) AS SalaryRank
FROM Employees;
 /* TAsk 3*/
 SELECT *
FROM (
    SELECT *,
           DENSE_RANK() OVER (PARTITION BY Department ORDER BY Salary DESC) AS DeptRank
    FROM Employees
) AS Ranked
WHERE DeptRank <= 2;
 /*Task 4*/
 SELECT *
FROM (
    SELECT *,
           ROW_NUMBER() OVER (PARTITION BY Department ORDER BY Salary ASC) AS MinSalRank
    FROM Employees
) AS Ranked
WHERE MinSalRank = 1;

/*task 5*/
SELECT *,
       SUM(Salary) OVER (PARTITION BY Department ORDER BY HireDate) AS RunningTotal
FROM Employees;

/*Task 6*/
SELECT *,
       SUM(Salary) OVER (PARTITION BY Department) AS DeptTotalSalary
FROM Employees;
/*task 7*/
SELECT *,
       AVG(Salary) OVER (PARTITION BY Department) AS DeptAvgSalary
FROM Employees;

/*Task 8*/
SELECT *,
       Salary - AVG(Salary) OVER (PARTITION BY Department) AS DiffFromDeptAvg
FROM Employees;

/*Task 9*/
SELECT *,
       AVG(Salary) OVER (ORDER BY HireDate ROWS BETWEEN 1 PRECEDING AND 1 FOLLOWING) AS MovingAvg
FROM Employees;

/*Task 10*/
SELECT TOP 3 *
FROM Employees
ORDER BY HireDate DESC;
SELECT SUM(Salary) AS Last3Total
FROM (
    SELECT TOP 3 Salary
    FROM Employees
    ORDER BY HireDate DESC
) AS Last3;
/*Task 11*/
SELECT *,
       AVG(Salary) OVER (ORDER BY HireDate ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS RunningAvg
FROM Employees;

/*Task 12*/
SELECT *,
       MAX(Salary) OVER (ORDER BY HireDate ROWS BETWEEN 2 PRECEDING AND 2 FOLLOWING) AS MaxSliding
FROM Employees;

/*Task 13*/
SELECT *,
       CAST(Salary AS FLOAT) / SUM(Salary) OVER (PARTITION BY Department) * 100 AS PercentOfDept
FROM Employees;
