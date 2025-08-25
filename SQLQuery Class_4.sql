
-- Create Database
CREATE DATABASE Test_1
GO

USE Test_1
GO

-- Edit Database Name
-- Method 1
ALTER DATABASE Test_1 -- OldDatabaseName
MODIFY NAME = Practice -- NewDatabaseName;

-- Method 2
EXEC sp_renamedb 'Test_1', 'Practice';

-- Delete Database
DROP DATABASE Practice;

-- Create a New Table
CREATE TABLE NewTableName (
    ID INT PRIMARY KEY IDENTITY(1,1),
    Name NVARCHAR(100),
    CreatedDate DATE
);

-- Add New Column in a Table
ALTER TABLE NewTableName
ADD Description NVARCHAR(255);

-- Remove Column from a Table
ALTER TABLE NewTableName
DROP COLUMN Description;

-- Edit Table Name
EXEC sp_rename 'NewTableName', 'Students';

-- Delete Table
DROP TABLE NewTableName;

-- View All Tables
SELECT name 
FROM sys.tables;