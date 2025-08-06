INSERT INTO Users (FullName, Email, MemberSince) VALUES
('Alice Johnson', 'alice@example.com', '2023-01-15'),
('Bob Smith', 'bob@example.com', '2022-09-10'),
('Charlie Brown', 'charlie@example.com', '2021-06-25');

INSERT INTO Books (Title, Author, Genre, PublishedYear) VALUES
('The Pragmatic Programmer', 'Andrew Hunt', 'Technology', 1999),
('Clean Code', 'Robert C. Martin', 'Technology', 2008),
('1984', 'George Orwell', 'Fiction', 1949),
('To Kill a Mockingbird', 'Harper Lee', 'Fiction', 1960),
('Atomic Habits', 'James Clear', 'Self-Help', 2018);

INSERT INTO BorrowRecords (UserID, BookID, BorrowDate, ReturnDate) VALUES
(1, 1, '2025-07-01', '2025-07-10'),
(2, 2, '2025-07-05', NULL),
(1, 3, '2025-07-08', '2025-07-15'),
(3, 4, '2025-07-10', NULL),
(2, 5, '2025-07-12', '2025-07-18');

INSERT INTO BookRatings (UserID, BookID, Rating, RatingDate) VALUES
(1, 1, 5, '2025-07-11'),
(2, 2, 4, '2025-07-06'),
(1, 3, 5, '2025-07-16'),
(3, 4, 3, '2025-07-12'),
(2, 5, 5, '2025-07-19');