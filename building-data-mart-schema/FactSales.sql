-- Check if the FactSales table already exists in the database
IF NOT EXISTS (SELECT *
FROM sys.objects
WHERE object_id = OBJECT_ID(N'[dbo].[FactSales]') AND type in (N'U'))
BEGIN
    -- Create the FactSales table to store transactional grain data
    CREATE TABLE [dbo].[FactSales]
    (
        [OrderLineSK] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
        -- Surrogate specific to the fact table order line
        [order_id] INT NOT NULL,
        -- Degenerate dimension linking back to the source order
        [BookSK] INT NOT NULL,
        -- Foreign key referencing DimBook
        [CustomerSK] INT NOT NULL,
        -- Foreign key referencing DimCustomer
        [OrderDateSK] INT NOT NULL,
        -- Foreign key referencing DimDate
        [LocationSK] INT NOT NULL,
        -- Foreign key referencing DimLocation
        [ShippingMethodSK] INT NOT NULL,
        -- Foreign key referencing DimShippingMethod
        [price] DECIMAL(10,2) NULL,
        -- Fact Measure: Price of the book for the order line
        [shipping_cost] DECIMAL(10,2) NULL,
        -- Fact Measure: Shipping cost proportionally allocated by line price compared to total order price

        -- Define foreign key constraints for referential integrity
        CONSTRAINT [FK_FactSales_DimBook] FOREIGN KEY ([BookSK]) REFERENCES [dbo].[DimBook]([BookSK]),
        CONSTRAINT [FK_FactSales_DimCustomer] FOREIGN KEY ([CustomerSK]) REFERENCES [dbo].[DimCustomer]([CustomerSK]),
        CONSTRAINT [FK_FactSales_DimDate] FOREIGN KEY ([OrderDateSK]) REFERENCES [dbo].[DimDate]([DateSK]),
        CONSTRAINT [FK_FactSales_DimLocation] FOREIGN KEY ([LocationSK]) REFERENCES [dbo].[DimLocation]([LocationSK]),
        CONSTRAINT [FK_FactSales_DimShippingMethod] FOREIGN KEY ([ShippingMethodSK]) REFERENCES [dbo].[DimShippingMethod]([ShippingMethodSK])
    );
-- End of table definition
END
GO -- Batch terminator
