-- Check if the DimCustomer table already exists in the database
IF NOT EXISTS (SELECT *
FROM sys.objects
WHERE object_id = OBJECT_ID(N'[dbo].[DimCustomer]') AND type in (N'U'))
BEGIN
    -- Create the DimCustomer dimension table
    CREATE TABLE [dbo].[DimCustomer]
    (
        [CustomerSK] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
        -- Surrogate key for the customer dimension, auto-incrementing
        [customer_id] INT NOT NULL,
        -- Core business key mapping to the source OLTP customer ID
        [first_name] VARCHAR(200) NULL,
        -- Customer's first name
        [last_name] VARCHAR(200) NULL,
        -- Customer's last name
        [email] VARCHAR(300) NULL,
        -- Customer's email address
        [start_date] DATETIME NOT NULL DEFAULT GETDATE(),
        -- SCD Type 2 tracking: Start date of this specific record version
        [end_date] DATETIME NULL,
        -- SCD Type 2 tracking: End date of this specific record version (NULL if current)
        [is_current] BIT NOT NULL DEFAULT 1
        -- SCD Type 2 tracking: Flag indicating if this is the active record version
    );
-- End of table definition
END
GO -- Batch terminator
