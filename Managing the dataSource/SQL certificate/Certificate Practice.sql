-- =============================================================================
-- Project     : SQL Essential Training - Hands-On Practice
-- Author      : Idris Mahamat
-- Date        : December 1, 2026
-- Course      : SQL Essential Training by Walter Shields
-- Platform    : LinkedIn Learning / CoderPad
-- Environment : Visual Studio Code (VS Code)
-- Database    : Chinook-style relational database (SQLite)
-- Reference   : Supplied 11-table entity-relationship diagram (ERD)
-- Description : Practical exercises in relational database querying,
--               data transformation, business analysis, and manipulation.
-- =============================================================================

-- 01. Data retrieval and sorting
-- Retrieve the first 20 tracks in alphabetical order, with their unit prices.

SELECT
    t.Name AS TrackName,
    t.UnitPrice AS Price
FROM Track AS t
ORDER BY t.Name ASC
LIMIT 20;


-- 02. Conditional logic and price classification
-- Categorize tracks according to their unit prices.

SELECT
    t.Name AS TrackName,
    t.Composer,
    t.UnitPrice AS Price,
    CASE
        WHEN t.UnitPrice <= 0.99 THEN 'Budget'
        WHEN t.UnitPrice < 1.50 THEN 'Regular'
        WHEN t.UnitPrice <= 1.99 THEN 'Premium'
        WHEN t.UnitPrice > 1.99 THEN 'Exclusive'
    END AS PriceCategory
FROM Track AS t
ORDER BY t.UnitPrice ASC;


-- 03. Combining conditional logic with table joins
-- Demonstrate INNER JOIN and CROSS JOIN across four tables.
-- CROSS JOIN produces every combination of track/album and invoice/customer
-- records. It does not establish an actual purchase relationship.
-- This educational query may return millions of rows.

SELECT
    t.TrackId,
    t.Name AS TrackName,
    a.Title AS AlbumTitle,
    t.UnitPrice AS Price,
    i.InvoiceId,
    c.CustomerId,
    CASE
        WHEN t.UnitPrice <= 0.99 THEN 'Budget'
        WHEN t.UnitPrice < 1.50 THEN 'Regular'
        WHEN t.UnitPrice <= 1.99 THEN 'Premium'
        WHEN t.UnitPrice > 1.99 THEN 'Exclusive'
    END AS PriceCategory
FROM Track AS t
INNER JOIN Album AS a
    ON t.AlbumId = a.AlbumId
CROSS JOIN Invoice AS i
INNER JOIN Customer AS c
    ON i.CustomerId = c.CustomerId
ORDER BY t.UnitPrice ASC;


-- 04. Alternative Cartesian join syntax
-- Demonstrate equivalent Cartesian-product behavior using comma-separated
-- joined table groups. Explicit CROSS JOIN is generally clearer.

SELECT
    t.TrackId,
    t.Name AS TrackName,
    a.Title AS AlbumTitle,
    t.UnitPrice AS Price,
    i.InvoiceId,
    c.CustomerId,
    CASE
        WHEN t.UnitPrice <= 0.99 THEN 'Budget'
        WHEN t.UnitPrice < 1.50 THEN 'Regular'
        WHEN t.UnitPrice <= 1.99 THEN 'Premium'
        WHEN t.UnitPrice > 1.99 THEN 'Exclusive'
    END AS PriceCategory
FROM
    (Track AS t
        INNER JOIN Album AS a ON t.AlbumId = a.AlbumId),
    (Invoice AS i
        INNER JOIN Customer AS c ON i.CustomerId = c.CustomerId)
ORDER BY t.UnitPrice ASC;


-- 05. Employee and customer sales analysis
-- Identify the support representatives assigned to customers associated
-- with the ten highest-value individual invoices.

SELECT
    e.EmployeeId,
    e.FirstName AS EmployeeFirstName,
    e.LastName AS EmployeeLastName,
    c.FirstName || ' ' || c.LastName AS CustomerName,
    i.Total AS IndividualSale
FROM Employee AS e
INNER JOIN Customer AS c
    ON c.SupportRepId = e.EmployeeId
INNER JOIN Invoice AS i
    ON i.CustomerId = c.CustomerId
ORDER BY i.Total DESC
LIMIT 10;


-- 05A. Schema-based purchase analysis (ERD reference)
-- InvoiceLine links purchased tracks to invoices. Its UnitPrice is the
-- transaction price; Track.UnitPrice is the catalog price.
-- SupportRepId identifies the assigned representative, not necessarily
-- the employee who personally processed the sale.

SELECT
    i.InvoiceId,
    il.InvoiceLineId,
    t.TrackId,
    t.Name AS TrackName,
    a.Title AS AlbumTitle,
    ar.Name AS ArtistName,
    c.CustomerId,
    c.FirstName || ' ' || c.LastName AS CustomerName,
    e.EmployeeId AS SupportRepId,
    il.UnitPrice AS PurchaseUnitPrice,
    il.Quantity,
    ROUND(il.UnitPrice * il.Quantity, 2) AS LineTotal
FROM InvoiceLine AS il
INNER JOIN Track AS t
    ON il.TrackId = t.TrackId
LEFT JOIN Album AS a
    ON t.AlbumId = a.AlbumId
LEFT JOIN Artist AS ar
    ON a.ArtistId = ar.ArtistId
INNER JOIN Invoice AS i
    ON il.InvoiceId = i.InvoiceId
INNER JOIN Customer AS c
    ON i.CustomerId = c.CustomerId
LEFT JOIN Employee AS e
    ON c.SupportRepId = e.EmployeeId
ORDER BY LineTotal DESC, il.InvoiceLineId
LIMIT 20;


-- 06. String manipulation and date processing
-- Demonstrate concatenation, UPPER, LENGTH, SUBSTR, and STRFTIME.
-- Calculate employee age in completed years as of the current UTC date.
-- Other useful text functions include LOWER, TRIM, and REPLACE.

SELECT
    e.EmployeeId,
    e.FirstName || ' ' || UPPER(e.LastName) AS EmployeeFullName,
    c.FirstName AS CustomerFirstName,
    c.PostalCode,
    i.Total AS IndividualSale,
    LENGTH(c.PostalCode) AS PostalCodeLength,
    SUBSTR(c.PostalCode, 1, 5) AS PostalCodePrefix,
    e.BirthDate,
    STRFTIME('%Y-%m-%d', e.BirthDate) AS FormattedBirthDate,
    CAST(STRFTIME('%Y', 'now') AS INTEGER)
        - CAST(STRFTIME('%Y', e.BirthDate) AS INTEGER)
        - (STRFTIME('%m-%d', 'now') < STRFTIME('%m-%d', e.BirthDate))
        AS Age
FROM Employee AS e
INNER JOIN Customer AS c
    ON c.SupportRepId = e.EmployeeId
INNER JOIN Invoice AS i
    ON i.CustomerId = c.CustomerId
ORDER BY i.Total ASC
LIMIT 10;


-- 07. Aggregate functions and invoice statistics
-- Calculate invoice count, total revenue, minimum, maximum, and average
-- invoice values. Round the average to three decimal places.

SELECT
    COUNT(*) AS InvoiceCount,
    SUM(Total) AS TotalRevenue,
    MIN(Total) AS MinimumInvoice,
    MAX(Total) AS MaximumInvoice,
    AVG(Total) AS AverageInvoice,
    ROUND(AVG(Total), 3) AS RoundedAverageInvoice
FROM Invoice;


-- 08. Customer purchasing analysis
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
-- End of SQL practice script
-- =============================================================================
/* -- Summarize invoice totals and average invoice values for US customers,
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

 */