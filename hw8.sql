/*Task 1*/
WITH ChangeGroups AS (
    SELECT
        [Step Number],
        Status,
        CASE 
            WHEN LAG(Status) OVER (ORDER BY [Step Number]) = Status THEN 0 
            ELSE 1 
        END AS IsNewGroup
    FROM Groupings
),
GroupNumbers AS (
    SELECT
        [Step Number],
        Status,
        SUM(IsNewGroup) OVER (ORDER BY [Step Number]) AS GroupID
    FROM ChangeGroups
)
SELECT
    MIN([Step Number]) AS [Min Step Number],
    MAX([Step Number]) AS [Max Step Number],
    Status,
    COUNT(*) AS [Consecutive Count]
FROM GroupNumbers
GROUP BY GroupID, Status
ORDER BY [Min Step Number];
/*task2*/
DECLARE @StartYear INT = 1975;
DECLARE @EndYear   INT = YEAR(GETDATE());

;WITH YearsCTE AS
(
    -- Generate all years from start to end
    SELECT @StartYear AS Yr
    UNION ALL
    SELECT Yr + 1
    FROM YearsCTE
    WHERE Yr + 1 <= @EndYear
),
HireYears AS
(
    SELECT DISTINCT YEAR(HIRE_DATE) AS HireYear
    FROM EMPLOYEES_N
),
MissingYears AS
(
    SELECT Yr
    FROM YearsCTE
    WHERE Yr NOT IN (SELECT HireYear FROM HireYears)
)
SELECT 
    CAST(MIN(Yr) AS VARCHAR(4)) + ' - ' + CAST(MAX(Yr) AS VARCHAR(4)) AS Years
FROM
(
    SELECT 
        Yr,
        Yr - ROW_NUMBER() OVER (ORDER BY Yr) AS grp
    FROM MissingYears
) t
GROUP BY grp
ORDER BY MIN(Yr)
OPTION (MAXRECURSION 0);
