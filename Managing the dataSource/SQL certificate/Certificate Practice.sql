-- Summarize invoice totals and average invoice values for US customers,
-- grouped by customer and billing city.

SELECT
    c.CustomerId,
    c.FirstName || ' ' || c.LastName AS CustomerName,
    SUBSTR(c.PostalCode, 1, 5) AS PostalCodePrefix,
    c.Country,
    i.BillingCity AS InvoiceCity,
    ROUND(SUM(i.Total), 2) AS TotalPurchases,
    ROUND(AVG(i.Total), 2) AS AveragePurchase
FROM Customer AS c
INNER JOIN Invoice AS i
    ON c.CustomerId = i.CustomerId
WHERE c.Country = 'USA'
GROUP BY
    c.CustomerId,
    CustomerName,
    PostalCodePrefix,
    c.Country,
    InvoiceCity
ORDER BY CustomerName ASC;


-- 09. Filtering grouped data with WHERE and HAVING
-- WHERE filters individual rows before aggregation.
-- HAVING filters groups after aggregation.
-- Find billing cities containing 'L' with an average invoice above 2.

SELECT
    i.BillingCountry AS Country,
    i.BillingCity AS City,
    ROUND(AVG(i.Total), 2) AS AverageInvoice
FROM Invoice AS i
WHERE i.BillingCity LIKE '%L%'
GROUP BY
    i.BillingCountry,
    i.BillingCity
HAVING AVG(i.Total) > 2
ORDER BY Country ASC, City ASC;


-- 10. Subqueries and nested queries
-- Retrieve invoices issued after the date of invoice 251.

SELECT
    i.InvoiceDate,
    i.BillingAddress,
    i.BillingCity
FROM Invoice AS i
WHERE i.InvoiceDate > (
    SELECT InvoiceDate
    FROM Invoice
    WHERE InvoiceId = 251
);


-- 11. Database views
-- Create a reusable view containing invoices billed in the United States.
-- IF NOT EXISTS prevents an error when the view already exists.

CREATE VIEW IF NOT EXISTS V_invoiceInUSA AS
SELECT *
FROM Invoice
WHERE BillingCountry = 'USA';

SELECT *
FROM V_invoiceInUSA;


-- 12. Data manipulation: INSERT, UPDATE, and DELETE
-- Run these exercises on a practice database only.
-- The transaction is rolled back to preserve the original records.
-- Enable foreign-key enforcement before starting the transaction.

PRAGMA foreign_keys = ON;

BEGIN TRANSACTION;

-- INSERT: Add a sample customer.
-- Supply a sample email for compatibility with the standard Chinook schema.
-- The ERD does not specify column nullability.

INSERT INTO Customer (
    FirstName,
    LastName,
    PostalCode,
    Email
)
VALUES (
    'Idris',
    'Mahamat',
    '49001',
    'practice@example.com'
);

-- UPDATE: Modify the title of an existing album.

UPDATE Album
SET Title = 'Kitorito'
WHERE AlbumId = 21;

-- DELETE: Remove artist 276 only if no album references that artist.
-- The additional condition avoids deleting a referenced parent record.

DELETE FROM Artist
WHERE ArtistId = 276
    AND NOT EXISTS (
        SELECT 1
        FROM Album
        WHERE Album.ArtistId = Artist.ArtistId
    );

-- Undo all three data modification exercises.

ROLLBACK;


-- 13. Pattern matching and record counting
-- Count customers whose last name begins with the letter G.

SELECT
    COUNT(*) AS CustomerCount
FROM Customer
WHERE LastName LIKE 'G%';


-- =============================================================================

