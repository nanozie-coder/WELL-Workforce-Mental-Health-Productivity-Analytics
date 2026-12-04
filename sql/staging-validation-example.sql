/*
WELL — simplified, read-only post-ingestion validation example.
Requires existing WELL_Analytics database and staging tables.
Not the full original D04.04 script or an installation sequence.
*/
USE [WELL_Analytics];
GO
SELECT 'Raw' AS Stage, COUNT_BIG(*) AS Records,
       COUNT(DISTINCT Employee_ID) AS Unique_Employees
FROM stg.Workforce_Import
UNION ALL
SELECT 'Validated', COUNT_BIG(*), COUNT(DISTINCT Employee_ID)
FROM stg.Workforce_Validated;

SELECT t.name AS Table_Name, COUNT(c.column_id) AS Column_Count
FROM sys.tables t
JOIN sys.schemas s ON t.schema_id = s.schema_id
JOIN sys.columns c ON t.object_id = c.object_id
WHERE s.name = 'stg' AND t.name IN ('Workforce_Import','Workforce_Validated')
GROUP BY t.name;

SELECT CASE WHEN COUNT_BIG(*) = 5000
             AND COUNT(DISTINCT Employee_ID) = 5000
            THEN 'PASS' ELSE 'REVIEW' END AS Validated_Population_Check
FROM stg.Workforce_Validated;
GO
