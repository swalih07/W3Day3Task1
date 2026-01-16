use BooksReport
CREATE TABLE Books (
    BookId INT PRIMARY KEY,
    Title VARCHAR(50)
);



CREATE TABLE Sales (
    SaleId INT IDENTITY(1,1) PRIMARY KEY,
    BookId INT NOT NULL,
    SaleDate DATE NOT NULL,
    SaleAmount DECIMAL(10,2) CHECK (SaleAmount > 0),
    FOREIGN KEY (BookId)
        REFERENCES Books(BookId)
        ON DELETE CASCADE
);


INSERT INTO Books (BookId, Title)
VALUES
(1, 'Clean Code'),
(2, 'The Pragmatic Programmer'),
(3, 'Introduction to Algorithms');



INSERT INTO Sales (BookId, SaleDate, SaleAmount)
VALUES
(1, '2024-01-10', 500.00),
(1, '2024-03-15', 700.00),
(2, '2024-06-20', 600.00),
(3, '2024-06-10', 1200.00);



SELECT * FROM Books;
SELECT * FROM Sales;



SELECT b.Title, SUM(s.SaleAmount) AS TotalSales
FROM Books b
JOIN Sales s ON b.BookId = s.BookId
GROUP BY b.Title;



SELECT b.Title,
       YEAR(s.SaleDate) AS SaleYear,
       SUM(s.SaleAmount) AS YearlySales
FROM Books b
JOIN Sales s ON b.BookId = s.BookId
GROUP BY b.Title, YEAR(s.SaleDate);


SELECT b.Title, SUM(s.SaleAmount) AS TotalSales
FROM Books b
JOIN Sales s ON b.BookId = s.BookId
GROUP BY b.Title
HAVING SUM(s.SaleAmount) > 900;



--CREATE PROCEDURE GetTotalSalesByBook
    --@BookTitle VARCHAR(150)
----AS
--BEGIN
    --SELECT b.Title, SUM(s.SaleAmount) AS TotalSales
    --FROM Books b
    --JOIN Sales s ON b.BookId = s.BookId
    --WHERE b.Title = @BookTitle
    --GROUP BY b.Title;
--END;



--CREATE FUNCTION GetAverageSaleAmount()
--RETURNS DECIMAL(10,2)
--AS
--    DECLARE @AvgSale DECIMAL(10,2);

   -- SELECT @AvgSale = AVG(SaleAmount)
    --FROM Sales;

    --RETURN @AvgSale;
--END;

