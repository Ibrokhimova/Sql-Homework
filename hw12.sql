DECLARE @SQL NVARCHAR(MAX) = N'';
SELECT @SQL = @SQL +
'
USE [' + name + '];
SELECT
    DB_NAME() AS DatabaseName,
    s.name AS SchemaName,
    t.name AS TableName,
    c.name AS ColumnName,
    ty.name AS DataType
FROM sys.tables t
INNER JOIN sys.schemas s ON t.schema_id = s.schema_id
INNER JOIN sys.columns c ON t.object_id = c.object_id
INNER JOIN sys.types ty ON c.user_type_id = ty.user_type_id;
'
FROM sys.databases
WHERE name NOT IN ('master','tempdb','model','msdb');
EXEC sp_executesql @SQL;



CREATE OR ALTER PROCEDURE usp_ListProceduresAndFunctions
    @DatabaseName SYSNAME = NULL
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @SQL NVARCHAR(MAX) = N'';
    IF @DatabaseName IS NOT NULL
    BEGIN
        SET @SQL = '
        USE [' + QUOTENAME(@DatabaseName) + '];
        SELECT
            DB_NAME() AS DatabaseName,
            s.name AS SchemaName,
            o.name AS ObjectName,
            o.type_desc AS ObjectType,
            p.parameter_id,
            p.name AS ParameterName,
            t.name AS DataType,
            p.max_length,
            p.precision,
            p.scale
        FROM sys.objects o
        INNER JOIN sys.schemas s ON o.schema_id = s.schema_id
        LEFT JOIN sys.parameters p ON o.object_id = p.object_id
        LEFT JOIN sys.types t ON p.user_type_id = t.user_type_id
        WHERE o.type IN (''P'', ''FN'', ''IF'', ''TF'') -- Procs + Functions
        ORDER BY s.name, o.name, p.parameter_id;';
    END
    ELSE
    BEGIN
        SELECT @SQL = @SQL + '
        USE [' + name + '];
        SELECT
            DB_NAME() AS DatabaseName,
            s.name AS SchemaName,
            o.name AS ObjectName,
            o.type_desc AS ObjectType,
            p.parameter_id,
            p.name AS ParameterName,
            t.name AS DataType,
            p.max_length,
            p.precision,
            p.scale
        FROM sys.objects o
        INNER JOIN sys.schemas s ON o.schema_id = s.schema_id
        LEFT JOIN sys.parameters p ON o.object_id = p.object_id
        LEFT JOIN sys.types t ON p.user_type_id = t.user_type_id
        WHERE o.type IN (''P'', ''FN'', ''IF'', ''TF'')
        ORDER BY s.name, o.name, p.parameter_id;
        '
        FROM sys.databases
        WHERE name NOT IN ('master','tempdb','model','msdb');
    END
    EXEC sp_executesql @SQL;
END;
GO

