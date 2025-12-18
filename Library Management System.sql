CREATE DATABASE labary;
USE labary;

CREATE TABLE Books (
book_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
title VARCHAR(50),
author VARCHAR(50),
published_year DATE DEFAULT (CURRENT_DATE),
is_avaliable BOOLEAN DEFAULT TRUE
);

CREATE TABLE Members(
member_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
member_name VARCHAR(250),
email VARCHAR(250),
phone_number VARCHAR(250),
join_date DATE DEFAULT (CURRENT_DATE)
);

CREATE TABLE Libraians (
librarain_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
librarain_name VARCHAR(250),
email VARCHAR(50),
phone_number VARCHAR(10),
hire_date DATE DEFAULT (CURRENT_DATE)
);

CREATE TABLE Loans (
loan_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
book_id INT,
member_id INT,
borrow_date DATE DEFAULT (CURRENT_DATE) ,
return_date DATE,
librarain_id INT,
FOREIGN KEY (book_id) REFERENCES Books(book_id),
FOREIGN KEY (member_id) REFERENCES Members(member_id ),
FOREIGN KEY (librarain_id) REFERENCES Libraians(librarain_id )
);

INSERT INTO Books(title ,author ,published_year)
VALUES('Game of thrones','jnowsnow','1999-01-04');

INSERT INTO Books(title ,author ,published_year)
VALUES ('avengers','mani','1998-10-06'),
 ('ben','watch','1959-07-14'),
 ('spiderman','war','2000-10-23');
 
 SELECT * FROM Books;
 
 INSERT INTO Members( member_name ,email ,phone_number, join_date)
 VALUES ('Manikanta','manikantaveerla2@gmail','9573357376','2004-01-04'),
 ('mahesh','mahesh@gmail','954876235','2008-10-05'),
 ('rohitsharma','rohit@gmail','9874562154','2005-04-09'),
 ('hulk','hulk@gmail','8756994125','2010-06-03');
 
 SELECT * FROM Members;
 
 -- Insert librarian records into the Librarians table
INSERT INTO Libraians (librarain_name, email, phone_number) 
VALUES  ('Nail Horn', 'nail@example.com', '4567891230'), 
('Garden McGraw', 'garden@example.com', '7894561230');

 SELECT * FROM Libraians ;
 
 -- Query one :  Borrow a Book (Insert into Borrowing Table and Update Book Availability)
 INSERT INTO Loans (book_id , member_id ,librarain_id, borrow_date)
 VALUES (1,1,1,CURRENT_DATE);
 
  SELECT * FROM Loans ;

UPDATE Books 
SET is_avaliable = FALSE
WHERE book_id = 1;

SELECT * FROM Books ;

-- Query 2: Return a Book (Update Return Date and Book Availability)

UPDATE Loans 
SET return_date =current_date
WHERE book_id = 1;

UPDATE Books 
SET is_avaliable = TRUE
WHERE book_id = 1;

SELECT * FROM Loans ;

-- Query-3: Check Available Books

SELECT * FROM Books
WHERE is_avaliable = TRUE ;

-- Query-4: View Member Loan History

SELECT 
M.member_name,
B.title,
L.borrow_date,
L.return_date
FROM Loans AS L
JOIN Members AS M
ON L.member_id = M.member_id 
JOIN Books AS B
ON L.book_id = B.book_id 
WHERE  M.member_id = 1 ;


-- Query-5: List Overdue Books (Books Not Returned in 14 Days)
SELECT 
M.member_name ,
B.title,
L.borrow_date
FROM Loans AS L
JOIN Members AS M 
ON L.member_id = M.member_id
JOIN Books AS B
ON L.book_id = B.book_id
WHERE return_date = NULL 
AND return_date < CURRENT_DATE - INTERVAL 14 DAY ;


 -- Query-6: List All Books by a Specific Author
 
 SELECT 
 title,
 author
 FROM Books
 WHERE author = 'war' ;
 
 -- Query-7: Find Books Published After a Certain Year
 
SELECT 
title,
published_year
FROM Books 
WHERE published_year = '1999-01-04' ;

-- Query-8: Count Total Books in the Library

SELECT
COUNT(book_id)
FROM Books ;

-- Query-9: View All Members Who Borrowed a Specific Book

SELECT 
M.member_name,
L.borrow_date,
L.return_date
FROM Loans AS L
JOIN Members AS M 
ON L.member_id = M.member_id
JOIN Books AS B 
ON L.book_id = B.book_id
WHERE B.title = 'Game of thrones';

-- Query-10: Find Borrowing History of a Specific Member

SELECT 
M.member_name,
B.title,
L.borrow_date,
L.return_date
FROM Loans AS L
JOIN Members AS M 
ON L.member_id = M.member_id
JOIN Books AS B 
ON L.book_id = B.book_id
WHERE M.member_id = '1' ;


-- Query-11: List All Available Books of a Specific AUTHOR

SELECT 
is_avaliable AS Available_books
FROM Books
WHERE author = 'mani';

-- Query-12: Calculate the Total Number of Books Borrowed by Each Member

SELECT 
member_name,
COUNT(L.book_id) AS Total_no_of_books
FROM Loans AS L
JOIN Members AS M
ON L.member_id =  M.member_id
GROUP BY M.member_name;


-- Query-13: List All Overdue Books Not Yet Returned

SELECT
M.member_name ,
B.title,
L.borrow_date
FROM Loans AS L
JOIN Members AS M 
ON L.member_id = M.member_id
JOIN Books AS B
ON L.book_id = B.book_id
WHERE L.return_date = NULL
AND L.return_date < CURRENT_DATE - INTERVAL 30 DAY ;

-- Query-14: List the Librarians Who Processed the Most Borrowings

SELECT 
librarain_name,
COUNT(L.loan_id) AS Most_Borrowings
FROM Loans AS L 
JOIN Libraians AS LI
ON L.librarain_id = LI.librarain_id 
GROUP BY LI.librarain_name
ORDER BY Most_Borrowings DESC ;

-- Query-15: Find All Books Borrowed But Not Yet Returned

SELECT 
M.member_name,
B.title,
L.borrow_date
FROM Loans AS L 
JOIN Members AS M
ON L.member_id = M.member_id
JOIN Books AS B
ON L.book_id = B.book_id
WHERE L.return_date = NULL ; 











 





