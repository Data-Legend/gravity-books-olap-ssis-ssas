-- Check if the gravity-books-data-mart database already exists
IF NOT EXISTS (SELECT *
FROM sys.databases
WHERE name = N'gravity-books-data-mart')
BEGIN
    -- Create the new destination database
    CREATE DATABASE [gravity-books-data-mart];
END
GO

-- Switch context to the new database before creating schema objects
USE [gravity-books-data-mart];
GO
