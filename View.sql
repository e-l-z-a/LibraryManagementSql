-- Top rated books

CREATE VIEW vw_TopRatedBooks AS
SELECT 
    B.Title,
    B.Genre,
    AVG(R.Rating) AS AvgRating
FROM Books B
JOIN BookRatings R ON B.BookID = R.BookID
GROUP BY B.Title, B.Genre
HAVING AVG(R.Rating) >= 4
ORDER BY AvgRating DESC;

--
SELECT * FROM vw_TopRatedBooks;
--