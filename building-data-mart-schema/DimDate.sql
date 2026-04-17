-- Check if the DimDate table already exists in the database
IF NOT EXISTS (SELECT *
FROM sys.objects
WHERE object_id = OBJECT_ID(N'[dbo].[DimDate]') AND type in (N'U'))
BEGIN
    -- Create the DimDate dimension table to handle temporal analytics
    CREATE TABLE [dbo].[DimDate]
    (
        [DateSK] INT NOT NULL PRIMARY KEY,
        -- Surrogate key for the date dimension, typically structured like YYYYMMDD
        [DateValue] DATE NOT NULL,
        -- The actual calendar date value
        [Year] INT NOT NULL,
        -- The calendar year
        [Month] INT NOT NULL,
        -- The calendar month (1-12)
        [Day] INT NOT NULL,
        -- The calendar day of month (1-31)
        [Quarter] INT NOT NULL
        -- The calendar quarter (1-4)
    );
-- End of table definition
END
GO -- Batch terminator
