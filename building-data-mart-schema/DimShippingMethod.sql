-- Check if the DimShippingMethod table already exists in the database
IF NOT EXISTS (SELECT *
FROM sys.objects
WHERE object_id = OBJECT_ID(N'[dbo].[DimShippingMethod]') AND type in (N'U'))
BEGIN
    -- Create the DimShippingMethod dimension table
    CREATE TABLE [dbo].[DimShippingMethod]
    (
        [ShippingMethodSK] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
        -- Surrogate key for the shipping method dimension
        [method_id] INT NOT NULL,
        -- Core business key mapping to the source shipping method
        [method_name] VARCHAR(100) NULL
        -- The name of the shipping method (e.g., standard, express)
    );
-- End of table definition
END
GO -- Batch terminator
