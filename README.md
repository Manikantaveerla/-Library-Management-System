
## 📚 Library Management System

The Library Management System is a relational database solution designed to streamline library operations. It automates inventory tracking, member registrations, and the borrowing lifecycle.

### 1. System Design & ERD

The system is built around four primary entities. The relationships are designed to ensure data integrity (e.g., a book cannot be borrowed if it doesn't exist in the inventory).

* **Books:** The catalog of available titles.
* **Members:** Individuals who can borrow books.
* **Librarians:** Staff responsible for managing the system.
* **Borrowing (Loans):** The junction table linking members and books with specific dates.

---

### 2. Database Implementation

Below are the SQL scripts to initialize the database schema. We use **Foreign Keys** to maintain referential integrity.

```sql
-- 1. Books Table
CREATE TABLE Books (
    BookID INT PRIMARY KEY AUTO_INCREMENT,
    Title VARCHAR(255) NOT NULL,
    Author VARCHAR(255),
    ISBN VARCHAR(20) UNIQUE,
    Status VARCHAR(20) DEFAULT 'Available' -- Available or Borrowed
);

-- 2. Members Table
CREATE TABLE Members (
    MemberID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(100),
    LastName VARCHAR(100),
    Email VARCHAR(100) UNIQUE,
    JoinDate DATE
);

-- 3. Librarians Table
CREATE TABLE Librarians (
    LibrarianID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100),
    EmployeeID VARCHAR(50) UNIQUE
);

-- 4. Borrowing Table
CREATE TABLE Borrowing (
    LoanID INT PRIMARY KEY AUTO_INCREMENT,
    BookID INT,
    MemberID INT,
    BorrowDate DATE,
    DueDate DATE,
    ReturnDate DATE NULL,
    FOREIGN KEY (BookID) REFERENCES Books(BookID),
    FOREIGN KEY (MemberID) REFERENCES Members(MemberID)
);

```

---

### 3. Core Functionalities & Queries

#### A. Borrowing a Book

To record a loan, we insert a record into the `Borrowing` table and simultaneously update the `Books` status to 'Borrowed'.

```sql
-- Record the loan
INSERT INTO Borrowing (BookID, MemberID, BorrowDate, DueDate)
VALUES (101, 5, CURRENT_DATE, DATE_ADD(CURRENT_DATE, INTERVAL 14 DAY));

-- Update book status
UPDATE Books SET Status = 'Borrowed' WHERE BookID = 101;

```

#### B. Returning a Book

When a book is returned, we update the `ReturnDate` and flip the book status back to 'Available'.

```sql
-- Mark return date
UPDATE Borrowing 
SET ReturnDate = CURRENT_DATE 
WHERE BookID = 101 AND MemberID = 5 AND ReturnDate IS NULL;

-- Make book available again
UPDATE Books SET Status = 'Available' WHERE BookID = 101;

```

#### C. Inventory & Availability Check

To see what is currently on the shelves:

```sql
SELECT Title, Author, ISBN 
FROM Books 
WHERE Status = 'Available';

```

---

### 4. Advanced Tracking

#### Member Loan History

Retrieve a full history for a specific member to see their reading habits and return punctuality.

```sql
SELECT b.Title, br.BorrowDate, br.ReturnDate
FROM Borrowing br
JOIN Books b ON br.BookID = b.BookID
WHERE br.MemberID = 5
ORDER BY br.BorrowDate DESC;

```

#### Detecting Overdue Books

This query identifies books that haven't been returned and have passed their 14-day due date.

```sql
SELECT m.FirstName, m.LastName, b.Title, br.DueDate
FROM Borrowing br
JOIN Members m ON br.MemberID = m.MemberID
JOIN Books b ON br.BookID = b.BookID
WHERE br.ReturnDate IS NULL 
AND br.DueDate < CURRENT_DATE;

```

---

### 5. Getting Started

1. **Environment:** Ensure you have a SQL environment (MySQL, PostgreSQL, or SQL Server).
2. **Execution:** Run the Table Creation scripts first, followed by Sample Data.
3. **Testing:** Use the "Borrowing" and "Returning" queries to test the status-switching logic.
