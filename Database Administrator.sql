-- Create Database
CREATE DATABASE MyAppDB;

-- Create Login User
CREATE LOGIN myapp_user WITH PASSWORD = 'abc123';

-- Use Database for Spacific User
USE MyAppDB;

-- Create User for myapp_user
CREATE USER myapp_user FOR LOGIN myapp_user;

EXEC sp_addrolemember 'db_owner', 'myapp_user';



-- Make user the DB owner in MyAppDB only EXEC sp_addrolemember 'db_owner', 'myapp_user';
CREATE SCHEMA DHK AUTHORIZATION dbo;
CREATE SCHEMA CTG AUTHORIZATION dbo;

-- Create Table for dbo
CREATE TABLE Goal ( 
	GoalID INT PRIMARY KEY,
	Title NVARCHAR(100),
	Description NVARCHAR(255),
	CreatedAt DATETIME DEFAULT GETDATE()
);

-- Create Table for dbo.DHK
CREATE TABLE DHK.Goal (
	GoalID INT PRIMARY KEY,
	Title NVARCHAR(100),
	Description NVARCHAR(255),
	CreatedAt DATETIME DEFAULT GETDATE()
);

-- Create Table for dbo.CTG
CREATE TABLE CTG.Goal (
	GoalID INT PRIMARY KEY,
	Title NVARCHAR(100),
	Description NVARCHAR(255),
	CreatedAt DATETIME DEFAULT GETDATE()
);

-- ===================================================
-- 1. Create Login and User – Full Table Control (Create/Read/Update/Delete)
-- Create Login
CREATE LOGIN table_crud_user WITH PASSWORD = 'StrongP@ssw0rd!';

-- Create User in InventoryDB
USE MyAppDB;
CREATE USER table_crud_user FOR LOGIN table_crud_user;

-- Grant permissions to create, read, update, delete tables
GRANT CREATE TABLE TO table_crud_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON DATABASE::InventoryDB TO table_crud_user;

-- =====================================================
-- 2. Create Login and User – Insert-Only Access
-- Create Login
CREATE LOGIN insert_only_user WITH PASSWORD = 'StrongP@ssw0rd!';

-- Create User in InventoryDB
USE MyAppDB;
CREATE USER insert_only_user FOR LOGIN insert_only_user;

-- Grant only INSERT permission
GRANT INSERT ON DATABASE::InventoryDB TO insert_only_user;

-- ======================================================
-- 3. Create Login and User – Update & Delete Only Access
-- Create Login
CREATE LOGIN update_delete_user WITH PASSWORD = 'StrongP@ssw0rd!';

-- Create User in InventoryDB
USE MyAppDB;
CREATE USER update_delete_user FOR LOGIN update_delete_user;

-- Grant only UPDATE and DELETE permissions
GRANT UPDATE, DELETE ON DATABASE::InventoryDB TO update_delete_user;

-- Backup Database
BACKUP DATABASE MyAppDB
TO DISK = 'D:\MyAppDB_Full.bak'
WITH FORMAT,
	MEDIANAME = 'MyAppDBBackup',
	NAME = 'Full Backup of MyAppDB';

-- Check Logical File Names in the Backup
RESTORE FILELISTONLY
FROM DISK = 'D:\MyAppDB_Full.bak';
	
 -- Only Restore Database
RESTORE DATABASE MyAppDB
FROM DISK = 'D:\MyAppDB_Full.bak';
