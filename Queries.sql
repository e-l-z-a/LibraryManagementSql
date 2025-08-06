--Books not yet returned

SELECT 
    BR.RecordID,
    U.FullName,
    B.Title,
    BR.BorrowDate
FROM BorrowRecords BR
JOIN Users U ON BR.UserID = U.UserID
JOIN Books B ON BR.BookID = B.BookID
WHERE BR.ReturnDate IS NULL;
------------------------------------------------------------------------------------------
--Most borrowed books

SELECT 
    B.Title,
    COUNT(BR.RecordID) AS BorrowCount
FROM Books B
JOIN BorrowRecords BR ON B.BookID = BR.BookID
GROUP BY B.Title
ORDER BY BorrowCount DESC;
------------------------------------------------------------------------------------------
--Top Readers

SELECT 
    U.FullName,
    COUNT(BR.RecordID) AS TotalBorrows
FROM Users U
JOIN BorrowRecords BR ON U.UserID = BR.UserID
GROUP BY U.FullName
ORDER BY TotalBorrows DESC;
------------------------------------------------------------------------------------------
--Top rated books by genre

SELECT 
    Genre,
    Title,
    AVG(Rating) AS AvgRating,
    RANK() OVER (PARTITION BY Genre ORDER BY AVG(Rating) DESC) AS GenreRank
FROM Books B
JOIN BookRatings R ON B.BookID = R.BookID
GROUP BY Genre, Title
ORDER BY Genre, GenreRank;

--Users who borrowed more than 1 book in last month
WITH BorrowCount AS (
    SELECT 
        UserID,
        COUNT(*) AS BorrowedCount
    FROM BorrowRecords
    WHERE BorrowDate >= DATEADD(MONTH, -1, GETDATE())
    GROUP BY UserID
)
SELECT U.FullName, B.BorrowedCount
FROM BorrowCount B
JOIN Users U ON U.UserID = B.UserID
WHERE B.BorrowedCount > 1;

--Books borrowed and rated 5 by same users
SELECT DISTINCT
    U.FullName,
    B.Title
FROM BorrowRecords BR
JOIN BookRatings R ON BR.UserID = R.UserID AND BR.BookID = R.BookID
JOIN Users U ON BR.UserID = U.UserID
JOIN Books B ON BR.BookID = B.BookID
WHERE R.Rating = 5;