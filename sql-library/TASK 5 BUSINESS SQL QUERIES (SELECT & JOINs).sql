

-- ============================================================================
-- TASK 5: BUSINESS SQL QUERIES (SELECT & JOINs)
-- ============================================================================

USE LibrarySystemDB;
GO

-- 1. Available Catalog
SELECT ISBN, Title 
FROM Book 
WHERE IsAvailable = 1 
ORDER BY Title;

-- 2. Premium Member Directory
SELECT MemberID, Name, Address 
FROM Member 
WHERE MembershipType = 'Premium';

-- 3. Count members who have borrowed at least one book
SELECT COUNT(DISTINCT MemberID) AS MembersWhoHaveBorrowed
FROM Borrowing;

-- 4. Membership Breakdown
SELECT MembershipType, COUNT(*) AS TotalMembers
FROM Member
GROUP BY MembershipType;

-- 5. Book & Publisher Directory
SELECT B.ISBN, B.Title, P.Name AS PublisherName, P.Address AS PublisherAddress
FROM Book B
INNER JOIN Publisher P ON B.PublisherID = P.PublisherID;

-- 6. Publisher Multi-Phone Directory
SELECT P.Name, PP.Phone
FROM Publisher P
LEFT JOIN Publisher_Phones PP ON P.PublisherID = PP.PublisherID;

-- 7. Complete Author-Book Catalog
SELECT B.Title, A.Name AS AuthorName, P.Name AS PublisherName
FROM Book B
INNER JOIN Book_Authors BA ON B.ISBN = BA.ISBN
INNER JOIN Author A ON BA.AuthorID = A.AuthorID
INNER JOIN Publisher P ON B.PublisherID = P.PublisherID;

-- 8. Currently Borrowed Books
SELECT M.Name AS MemberName, M.MembershipType, B.Title, Br.BorrowDate
FROM Borrowing Br
INNER JOIN Member M ON Br.MemberID = M.MemberID
INNER JOIN Book B ON Br.ISBN = B.ISBN
WHERE Br.ReturnDate IS NULL;

-- 9. Member Borrowing Volume
SELECT M.MemberID, M.Name, COUNT(Br.ISBN) AS TotalBorrowed
FROM Member M
INNER JOIN Borrowing Br ON M.MemberID = Br.MemberID
GROUP BY M.MemberID, M.Name
ORDER BY TotalBorrowed DESC;

-- 10. Inactive Members Report
SELECT M.MemberID, M.Name, M.MembershipType
FROM Member M
LEFT OUTER JOIN Borrowing Br ON M.MemberID = Br.MemberID
WHERE Br.ISBN IS NULL;

-- 11. Unborrowed Books Audit
SELECT B.ISBN, B.Title, P.Name AS PublisherName
FROM Book B
INNER JOIN Publisher P ON B.PublisherID = P.PublisherID
LEFT OUTER JOIN Borrowing Br ON B.ISBN = Br.ISBN
WHERE Br.MemberID IS NULL;

-- 12. Publisher Supply Count
SELECT P.Name, COUNT(B.ISBN) AS TotalBooks
FROM Publisher P
LEFT OUTER JOIN Book B ON P.PublisherID = B.PublisherID
GROUP BY P.PublisherID, P.Name;

-- 13. Co-Authored Books
SELECT B.ISBN, B.Title, COUNT(BA.AuthorID) AS Author_Count
FROM Book B
INNER JOIN Book_Authors BA ON B.ISBN = BA.ISBN
GROUP BY B.ISBN, B.Title
HAVING COUNT(BA.AuthorID) > 1;

-- 14. Top Reading Members
SELECT M.Name, M.MembershipType
FROM Member M
INNER JOIN Borrowing Br ON M.MemberID = Br.MemberID
GROUP BY M.MemberID, M.Name, M.MembershipType
HAVING COUNT(Br.ISBN) > 2;

-- 15. Loan Duration Analysis
SELECT M.Name AS MemberName, B.Title, Br.BorrowDate, Br.ReturnDate,
       DATEDIFF(DAY, Br.BorrowDate, Br.ReturnDate) AS DaysKept
FROM Borrowing Br
INNER JOIN Member M ON Br.MemberID = M.MemberID
INNER JOIN Book B ON Br.ISBN = B.ISBN
WHERE Br.ReturnDate IS NOT NULL;

-- 16. Premium vs. Regular Borrowing Activity
SELECT M.MembershipType, COUNT(Br.ISBN) AS TotalTransactions
FROM Member M
LEFT JOIN Borrowing Br ON M.MemberID = Br.MemberID
GROUP BY M.MembershipType;

-- 17. Author Productivity Report
SELECT A.Name, COUNT(BA.ISBN) AS TotalBooksWritten
FROM Author A
LEFT OUTER JOIN Book_Authors BA ON A.AuthorID = BA.AuthorID
GROUP BY A.AuthorID, A.Name;

-- 18. Most Popular Book
SELECT TOP (1) B.Title, B.ISBN, COUNT(Br.MemberID) AS TimesBorrowed
FROM Book B
INNER JOIN Borrowing Br ON B.ISBN = Br.ISBN
GROUP BY B.Title, B.ISBN
ORDER BY TimesBorrowed DESC, B.ISBN;
GO