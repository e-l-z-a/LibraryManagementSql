# 📚 Library Management SQL Project

A SQL Server project for managing a library book borrowing and recommendation system.  
Designed to demonstrate *intermediate to advanced SQL skills* for interviews and portfolio showcase.

---

## 📌 Features

- 🎯 Normalized relational database schema
- 📊 Advanced SQL queries for reporting and recommendations
- ⚙️ Stored procedures with parameters
- 🔁 Trigger-based logging of returns
- 👁️ Views for reusable business logic
- 🧠 Use of CTEs, window functions

---

## 🗂️ Technologies

- SQL Server 2019+
- SQL Server Management Studio (SSMS)
- ER Diagram designed with [dbdiagram.io](https://dbdiagram.io)

## 🧱 Database Tables

| Table | Description |
|-------|-------------|
| Users | Library members |
| Books | Catalog of books |
| BorrowRecords | Tracks borrowing history |
| BookRatings | Stores user book ratings |
| ReturnLogs | (Optional) Trigger logs returns |

---

## 🗺️ ER Diagram
![Untitled](https://github.com/user-attachments/assets/41421938-d916-493c-b58c-7dd4abe87ef7)


## Advanced Queries

- Books not yet returned
- Most borrowed books
- Top readers
- Top rated books by genre (with window function)
- CTE for active borrowers
- Complex joins and subqueries

## Stored Procedures

- usp_GetTopRatedBooksByGenre
- usp_GetUserBorrowHistory

## Trigger

- trg_AutoLogReturn → auto inserts into ReturnLogs when a book is returned

## How to Run

1. Create database in SQL Server Management Studio
2. Run CreateDB&Tables.sql
3. Run SampleData.sql
4. Run StoredProcedures.sql
5. Run Triggers.sql
6. Run Views.sql
7. Execute example queries in Queries.sql

## Author
Sandra Leo
