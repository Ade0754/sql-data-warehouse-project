/*
Create Database and Schemas

Script purpose: This script creates a new database named 'DataWarehouse' after checking if it already exists. If the database exists, it is dropped and recreated.
Additionally, the script sets up 3 schemas within the database: 'bronze', 'silver', and 'gold'.

WARNING: Runinng this script will drop the entire 'DataWarehouse' database if it exists.
All data in the database will be permanently deleted. Proceed with caution and ensure you have proper backups runing this script.
*/


USE master;
GO

-- Drop and recreate the 'DataWarehouse' database
IF EXISTS (SELECT 1 FROM sys.databases WHERE name = 'DataWarehouse')
BEGIN
	ALTER DATABASE DataWarehouse SET SINGLE_USER WITH ROLLBACK IMMEDAITE;
	DROP DATABASE DataWarehouse;
END;
GO

-- Create the DataWarehouse' database
CREATE DATABASE DataWarehouse;
GO

USE DataWarehouse;
GO

--Create Schemas
CREATE SCHEMA bronze;
GO

CREATE SCHEMA silver;
GO

CREATE SCHEMA gold;
