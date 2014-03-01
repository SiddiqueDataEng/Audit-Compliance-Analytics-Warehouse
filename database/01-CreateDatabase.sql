/*
 * Audit Compliance Analytics Warehouse
 * Project #54 - Complete Database Implementation
 * SQL Server 2008/2012
 * Technology: MSSQL, SSRS
 * Created: 2014
 */

USE master;
GO

IF EXISTS (SELECT name FROM sys.databases WHERE name = 'AuditDW')
BEGIN
    ALTER DATABASE AuditDW SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE AuditDW;
END
GO

CREATE DATABASE AuditDW
ON PRIMARY
(
    NAME = 'AuditDW_Data',
    FILENAME = 'C:\SQLData\AuditDW_Data.mdf',
    SIZE = 100MB,
    MAXSIZE = 5GB,
    FILEGROWTH = 10MB
)
LOG ON
(
    NAME = 'AuditDW_Log',
    FILENAME = 'C:\SQLData\AuditDW_Log.ldf',
    SIZE = 50MB,
    MAXSIZE = 1GB,
    FILEGROWTH = 5MB
);
GO

ALTER DATABASE AuditDW SET RECOVERY SIMPLE;
ALTER DATABASE AuditDW SET AUTO_UPDATE_STATISTICS ON;
GO

USE AuditDW;
GO

PRINT 'Database AuditDW created successfully';
PRINT 'Project: Audit Compliance Analytics Warehouse';
PRINT 'Description: Regulatory reporting support';
GO
