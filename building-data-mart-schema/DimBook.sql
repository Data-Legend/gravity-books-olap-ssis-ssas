-- Check if the DimBook table already exists in the database
IF NOT EXISTS (SELECT *
FROM sys.objects
WHERE object_id = OBJECT_ID(N'[dbo].[DimBook]') AND type in (N'U'))
BEGIN
    -- Create the DimBook dimension table
    CREATE TABLE [dbo].[DimBook]
    (
        [BookSK] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
        -- Surrogate key for the book dimension, auto-incrementing
        [book_id] INT NOT NULL,
        -- Core business key mapping to the source OLTP book ID
        [title] VARCHAR(400) NULL,
        -- Book title
        [isbn13] VARCHAR(13) NULL,
        -- Standard 13-digit ISBN
        [language_name] VARCHAR(50) NULL,
        -- Name of the book's language
        [num_pages] INT NULL,
        -- Number of pages in the book
        [publication_date] DATE NULL,
        -- The date the book was published
        [publisher_name] VARCHAR(400) NULL,
        -- Name of the publisher
        [author_name] VARCHAR(1000) NULL
        -- Name of the author(s)
    );
-- End of table definition
END
GO -- Batch terminator
