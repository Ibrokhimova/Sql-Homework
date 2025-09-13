DECLARE @IndexMetadata TABLE (
    TableName NVARCHAR(256),
    IndexName NVARCHAR(256),
    IndexType NVARCHAR(60),
    ColumnName NVARCHAR(256),
    ColumnType NVARCHAR(60)
);

INSERT INTO @IndexMetadata
SELECT  
    t.name AS TableName,
    ind.name AS IndexName,
    ind.type_desc AS IndexType,
    col.name AS ColumnName,
    typ.name AS ColumnType
FROM 
    sys.indexes ind 
    INNER JOIN sys.index_columns ic ON ind.object_id = ic.object_id AND ind.index_id = ic.index_id 
    INNER JOIN sys.columns col ON ic.object_id = col.object_id AND ic.column_id = col.column_id 
    INNER JOIN sys.tables t ON ind.object_id = t.object_id 
    INNER JOIN sys.types typ ON col.user_type_id = typ.user_type_id
WHERE 
    ind.is_primary_key = 0 
ORDER BY 
    t.name, ind.name, ic.key_ordinal;

DECLARE @HtmlBody NVARCHAR(MAX) = N'
<html>
<head>
  <style>
    table {
      border-collapse: collapse;
      width: 100%;
    }
    th, td {
      border: 1px solid #dddddd;
      padding: 8px;
      text-align: left;
      font-family: Arial;
    }
    th {
      background-color: #f2f2f2;
    }
    tr:nth-child(even) {
      background-color: #f9f9f9;
    }
  </style>
</head>
<body>
  <h3>SQL Server Index Metadata Report</h3>
  <table>
    <tr>
      <th>Table Name</th>
      <th>Index Name</th>
      <th>Index Type</th>
      <th>Column Name</th>
      <th>Column Type</th>
    </tr>';

SELECT @HtmlBody += '
    <tr>
      <td>' + TableName + '</td>
      <td>' + IndexName + '</td>
      <td>' + IndexType + '</td>
      <td>' + ColumnName + '</td>
      <td>' + ColumnType + '</td>
    </tr>'
FROM @IndexMetadata;

SET @HtmlBody += '
  </table>
</body>
</html>';

EXEC msdb.dbo.sp_send_dbmail
    @profile_name = 'YourMailProfileName', 
    @recipients = 'recipient@example.com', 
    @subject = 'SQL Server Index Metadata Report',
    @body = @HtmlBody,
    @body_format = 'HTML';