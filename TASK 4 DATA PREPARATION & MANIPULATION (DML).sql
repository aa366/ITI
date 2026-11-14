-- ============================================================================
-- TASK 4: DATA PREPARATION & MANIPULATION (DML)
-- ============================================================================

USE LibrarySystemDB;
GO

-- Part A: Data Insertion (INSERT)

-- 4 Publishers (Publisher 4 has no books)
INSERT INTO Publisher (PublisherID, Name, Address) VALUES
(1, 'Tech Press', 'Cairo'),
(2, 'Ocean Books', 'Alexandria'),
(3, 'Pyramid Pubs', 'Giza'),
(4, 'Empty Publisher', 'Cairo');

-- Publisher Phones (Publishers 1 & 2 have multiple)
INSERT INTO Publisher_Phones (PublisherID, Phone) VALUES
(1, '0100000001'), (1, '0100000002'),
(2, '0110000001'), (2, '0110000002'),
(3, '0120000001');

-- 6 Authors
INSERT INTO Author (AuthorID, Name, Address) VALUES
(1, 'Ahmed Ali', 'Cairo'),
(2, 'Sara Hassan', 'Alexandria'),
(3, 'Khaled Omar', 'Giza'),
(4, 'Mona Zaki', 'Cairo'),
(5, 'Tarek Nour', 'Alexandria'),
(6, 'Heba Youssef', 'Giza');

-- 8 Books (2 never borrowed: ISBN 7 & 8)
INSERT INTO Book (ISBN, Title, IsAvailable, PublisherID) VALUES
('ISBN-1', 'SQL Basics', 0, 1),
('ISBN-2', 'Advanced SQL', 0, 1),
('ISBN-3', 'C# Programming', 1, 2),
('ISBN-4', 'Python for AI', 1, 2),
('ISBN-5', 'Web Dev 101', 1, 3),
('ISBN-6', 'Data Science', 0, 3),
('ISBN-7', 'Unborrowed Book A', 1, 1),
('ISBN-8', 'Unborrowed Book B', 1, 2);

-- Book_Authors (Books 1 & 2 have multiple authors)
INSERT INTO Book_Authors (ISBN, AuthorID) VALUES
('ISBN-1', 1), ('ISBN-1', 2),
('ISBN-2', 3), ('ISBN-2', 4),
('ISBN-3', 5), ('ISBN-4', 6),
('ISBN-5', 1), ('ISBN-6', 2),
('ISBN-7', 3), ('ISBN-8', 4);

-- 6 Members (Members 5 & 6 never borrowed)
INSERT INTO Member (MemberID, Name, Address, MembershipType) VALUES
(1, 'Ali', 'Cairo', 'Regular'),
(2, 'Basma', 'Alexandria', 'Regular'),
(3, 'Amr', 'Giza', 'Premium'),
(4, 'Dina', 'Cairo', 'Premium'),
(5, 'Ehab', 'Alexandria', 'Regular'),
(6, 'Farah', 'Giza', 'Premium');

-- 10 Borrowing Records (Active loans have ReturnDate IS NULL)
INSERT INTO Borrowing (MemberID, ISBN, BorrowDate, ReturnDate) VALUES
(1, 'ISBN-1', CAST(DATEADD(DAY, -7, GETDATE()) AS DATE), NULL), -- Active
(2, 'ISBN-2', CAST(DATEADD(DAY, -5, GETDATE()) AS DATE), NULL), -- Active
(3, 'ISBN-6', CAST(DATEADD(DAY, -3, GETDATE()) AS DATE), NULL), -- Active
(1, 'ISBN-3', '2022-12-01', '2022-12-10'),
(1, 'ISBN-4', '2022-11-01', '2022-11-15'),
(2, 'ISBN-3', '2022-10-01', '2022-10-05'),
(3, 'ISBN-5', '2022-09-01', '2022-09-20'),
(4, 'ISBN-1', '2022-08-01', '2022-08-10'),
(4, 'ISBN-2', '2022-07-01', '2022-07-15'),
(4, 'ISBN-3', '2022-06-01', '2022-06-12');
GO

-- Part B: Data Updates (UPDATE)

-- 1. Address Change
UPDATE Member
SET Address = 'New Cairo'
WHERE MemberID = 1;

-- 2. Membership Upgrade
UPDATE Member
SET MembershipType = 'Premium'
WHERE Address = 'Alexandria' AND MembershipType = 'Regular';

-- 3. Book Return Processing (Assume Member 1 returns ISBN-1)
BEGIN TRANSACTION;

UPDATE Borrowing
SET ReturnDate = CAST(GETDATE() AS DATE)
WHERE MemberID = 1 AND ISBN = 'ISBN-1' AND ReturnDate IS NULL;

IF @@ROWCOUNT = 0
BEGIN
    ROLLBACK TRANSACTION;
    ;THROW 50001, 'No active borrowing record was found for this member and book.', 1;
END;

UPDATE Book
SET IsAvailable = 1
WHERE ISBN = 'ISBN-1';

COMMIT TRANSACTION;

-- 4. Publisher Contact Update
UPDATE Publisher_Phones
SET Phone = '0109999999'
WHERE PublisherID = 1 AND Phone = '0100000001';
GO
