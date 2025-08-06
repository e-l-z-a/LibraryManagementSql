-- Get Top-Rated Books by Genre

CREATE PROCEDURE usp_GetTopRatedBooksByGenre
    @Genre NVARCHAR(50)
AS
BEGIN
    SELECT 
        B.Title,
        AVG(R.Rating) AS AvgRating
    FROM Books B
    JOIN BookRatings R ON B.BookID = R.BookID
    WHERE B.Genre = @Genre
    GROUP BY B.Title
    HAVING AVG(R.Rating) >= 4
    ORDER BY AvgRating DESC;
END;
--
EXEC usp_GetTopRatedBooksByGenre 'Technology';
--

---------------------------------------------------------------------------------------------------------------------------

--Get User borrow History

CREATE PROCEDURE usp_GetUserBorrowHistory
    @UserID INT
AS
BEGIN
    SELECT 
        B.Title,
        BR.BorrowDate,
        BR.ReturnDate
    FROM BorrowRecords BR
    JOIN Books B ON BR.BookID = B.BookID
    WHERE BR.UserID = @UserID
    ORDER BY BR.BorrowDate DESC;
END;

--
EXEC usp_GetUserBorrowHistory 1;
--

------------------------------------------------------------------------------------------