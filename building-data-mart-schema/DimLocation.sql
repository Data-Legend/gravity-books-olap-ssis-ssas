-- Check if the DimLocation table already exists in the database
IF NOT EXISTS (SELECT *
FROM sys.objects
WHERE object_id = OBJECT_ID(N'[dbo].[DimLocation]') AND type in (N'U'))
BEGIN
    -- Create the DimLocation dimension table mapping to shipping addresses
    CREATE TABLE [dbo].[DimLocation]
    (
        [LocationSK] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
        -- Surrogate key for the location dimension, auto-incrementing
        [address_id] INT NOT NULL,
        -- Core business key mapping to the source OLTP address ID
        [street_number] VARCHAR(50) NULL,
        -- Street number for the address
        [street_name] VARCHAR(200) NULL,
        -- Street name for the address
        [city] VARCHAR(200) NULL,
        -- City of the address
        [country_name] VARCHAR(200) NULL,
        -- Country name of the address
        [start_date] DATETIME NOT NULL DEFAULT GETDATE(),
        -- SCD Type 2 tracking: Start date of this location record
        [end_date] DATETIME NULL,
        -- SCD Type 2 tracking: End date of this location record
        [is_current] BIT NOT NULL DEFAULT 1
        -- SCD Type 2 tracking: Flag to denote current record validity
    );
-- End of table definition
END
GO -- Batch terminator
