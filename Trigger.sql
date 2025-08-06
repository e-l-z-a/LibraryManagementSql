-- Auto Log return into ReturnLogs Table

CREATE TRIGGER trg_AutoLogReturn
ON BorrowRecords
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF UPDATE(ReturnDate)
    BEGIN
        INSERT INTO ReturnLogs (UserID, BookID, ReturnedAt)
        SELECT 
            inserted.UserID,
            inserted.BookID,
            inserted.ReturnDate
        FROM inserted
        WHERE inserted.ReturnDate IS NOT NULL;
    END
END;


--
--To test the trigger

UPDATE BorrowRecords
SET ReturnDate = GETDATE()
WHERE RecordID = 2;
