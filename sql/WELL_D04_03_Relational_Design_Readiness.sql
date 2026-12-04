/*
WELL — D04.03 Relational Database Design Readiness
Historical pre-implementation checkpoint (before D04.04).
Read-only: does not create, alter or delete database objects.
*/
USE [WELL_Analytics];
GO
SELECT
    DB_NAME() AS Database_Name,
    (SELECT COUNT(*) FROM sys.schemas
     WHERE name IN ('stg','dw','analytics','audit','ref')) AS Custom_Schemas,
    (SELECT COUNT(*) FROM sys.tables WHERE is_ms_shipped = 0) AS Existing_User_Tables,
    (SELECT COUNT(*) FROM sys.views WHERE is_ms_shipped = 0) AS Existing_User_Views,
    CASE WHEN DB_NAME() = 'WELL_Analytics'
        AND (SELECT COUNT(*) FROM sys.schemas
             WHERE name IN ('stg','dw','analytics','audit','ref')) = 5
        AND (SELECT COUNT(*) FROM sys.tables WHERE is_ms_shipped = 0) = 0
        AND (SELECT COUNT(*) FROM sys.views WHERE is_ms_shipped = 0) = 0
        THEN 'READY FOR IMPLEMENTATION' ELSE 'REVIEW REQUIRED'
    END AS Database_Status;
GO
-- REVIEW REQUIRED is expected after implementation.
-- Do not drop existing objects to make this historical check pass.
