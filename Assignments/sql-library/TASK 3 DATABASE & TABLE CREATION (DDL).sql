-- TASK 3: DATABASE & TABLE CREATION (DDL)
-- Target Platform: Microsoft SQL Server (T-SQL)
-- ============================================================================

CREATE DATABASE LibrarySystemDB;
GO

USE LibrarySystemDB;
GO

-- 1. Publisher Table
CREATE TABLE Publisher (
    PublisherID INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Address VARCHAR(200) NOT NULL
);

-- 2. Publisher_Phones Table (Composite PK)
CREATE TABLE Publisher_Phones (
    PublisherID INT NOT NULL,
    Phone VARCHAR(20) NOT NULL,
    PRIMARY KEY (PublisherID, Phone),
    FOREIGN KEY (PublisherID) REFERENCES Publisher(PublisherID)
        ON UPDATE CASCADE ON DELETE CASCADE
);

-- 3. Author Table
CREATE TABLE Author (
    AuthorID INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Address VARCHAR(200) NOT NULL
);

-- 4. Book Table
CREATE TABLE Book (
    ISBN VARCHAR(20) PRIMARY KEY,
    Title VARCHAR(200) NOT NULL,
    IsAvailable BIT NOT NULL DEFAULT 1,
    PublisherID INT NOT NULL,
    FOREIGN KEY (PublisherID) REFERENCES Publisher(PublisherID)
        ON UPDATE CASCADE ON DELETE CASCADE
);

-- 5. Book_Authors Table (Composite PK)
CREATE TABLE Book_Authors (
    ISBN VARCHAR(20) NOT NULL,
    AuthorID INT NOT NULL,
    PRIMARY KEY (ISBN, AuthorID),
    FOREIGN KEY (ISBN) REFERENCES Book(ISBN)
        ON UPDATE CASCADE ON DELETE CASCADE,
    FOREIGN KEY (AuthorID) REFERENCES Author(AuthorID)
        ON UPDATE CASCADE ON DELETE CASCADE
);

-- 6. Member Table
CREATE TABLE Member (
    MemberID INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Address VARCHAR(200) NOT NULL,
    MembershipType VARCHAR(20) NOT NULL,
    CHECK (MembershipType IN ('Premium', 'Regular'))
);

-- 7. Borrowing Table (Composite PK)
CREATE TABLE Borrowing (
    MemberID INT NOT NULL,
    ISBN VARCHAR(20) NOT NULL,
    BorrowDate DATE NOT NULL,
    ReturnDate DATE NULL,
    PRIMARY KEY (MemberID, ISBN, BorrowDate),
    FOREIGN KEY (MemberID) REFERENCES Member(MemberID)
        ON UPDATE CASCADE ON DELETE CASCADE,
    FOREIGN KEY (ISBN) REFERENCES Book(ISBN)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CHECK (ReturnDate IS NULL OR ReturnDate >= BorrowDate)
);

-- A member may have only one unreturned loan at a time.
CREATE UNIQUE INDEX UX_Borrowing_OneActiveLoanPerMember
    ON Borrowing (MemberID)
    WHERE ReturnDate IS NULL;
GO