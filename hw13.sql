DECLARE @Year INT = 2025;
DECLARE @Month INT = 8;
DECLARE @StartDate DATE = DATEFROMPARTS(@Year, @Month, 1);
DECLARE @EndDate DATE = EOMONTH(@StartDate);
WITH Dates AS (
    SELECT @StartDate AS CalendarDate
    UNION ALL
    SELECT DATEADD(DAY, 1, CalendarDate)
    FROM Dates
    WHERE CalendarDate < @EndDate
),
Calendar AS (
    SELECT 
        CalendarDate,
        DATEPART(WEEK, CalendarDate) - DATEPART(WEEK, @StartDate) + 1 AS WeekNum,
        DATENAME(WEEKDAY, CalendarDate) AS WeekDay,
        DATEPART(WEEKDAY, CalendarDate) AS WeekDayNum
    FROM Dates
)
SELECT
    MAX(CASE WHEN DATENAME(WEEKDAY, CalendarDate) = 'Sunday' THEN DAY(CalendarDate) END) AS Sunday,
    MAX(CASE WHEN DATENAME(WEEKDAY, CalendarDate) = 'Monday' THEN DAY(CalendarDate) END) AS Monday,
    MAX(CASE WHEN DATENAME(WEEKDAY, CalendarDate) = 'Tuesday' THEN DAY(CalendarDate) END) AS Tuesday,
    MAX(CASE WHEN DATENAME(WEEKDAY, CalendarDate) = 'Wednesday' THEN DAY(CalendarDate) END) AS Wednesday,
    MAX(CASE WHEN DATENAME(WEEKDAY, CalendarDate) = 'Thursday' THEN DAY(CalendarDate) END) AS Thursday,
    MAX(CASE WHEN DATENAME(WEEKDAY, CalendarDate) = 'Friday' THEN DAY(CalendarDate) END) AS Friday,
    MAX(CASE WHEN DATENAME(WEEKDAY, CalendarDate) = 'Saturday' THEN DAY(CalendarDate) END) AS Saturday
FROM Calendar
GROUP BY WeekNum
ORDER BY WeekNum
OPTION (MAXRECURSION 1000);
