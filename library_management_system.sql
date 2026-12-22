-- ============================================================================
-- PROJECT: Library Management System (Relational Database & SQL Analytics)
-- AUTHOR: Sruthy | Luminar Technolab (PY DS ML AUG 2026)
-- ============================================================================

DROP DATABASE IF EXISTS library_management_db;
CREATE DATABASE library_management_db;
USE library_management_db;

-- ----------------------------------------------------------------------------
-- 1. DDL: CREATE NORMALIZED TABLES WITH CONSTRAINTS
-- ----------------------------------------------------------------------------

CREATE TABLE Authors (
    author_id INT AUTO_INCREMENT PRIMARY KEY,
    author_name VARCHAR(100) NOT NULL,
    country VARCHAR(60) DEFAULT 'India'
);

CREATE TABLE Books (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(180) NOT NULL,
    genre VARCHAR(60) NOT NULL,
    author_id INT NOT NULL,
    published_year INT CHECK (published_year >= 1800),
    total_copies INT NOT NULL DEFAULT 1 CHECK (total_copies >= 0),
    available_copies INT NOT NULL DEFAULT 1 CHECK (available_copies >= 0),
    CONSTRAINT fk_books_author FOREIGN KEY (author_id) REFERENCES Authors(author_id)
        ON DELETE RESTRICT ON UPDATE CASCADE
);

CREATE TABLE Members (
    member_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    phone VARCHAR(15) NOT NULL,
    membership_type ENUM('Student', 'Faculty', 'Public') DEFAULT 'Student',
    join_date DATE NOT NULL
);

CREATE TABLE Book_Loans (
    loan_id INT AUTO_INCREMENT PRIMARY KEY,
    book_id INT NOT NULL,
    member_id INT NOT NULL,
    issue_date DATE NOT NULL,
    due_date DATE NOT NULL,
    return_date DATE DEFAULT NULL,
    fine_amount DECIMAL(8, 2) DEFAULT 0.00,
    CONSTRAINT fk_loans_book FOREIGN KEY (book_id) REFERENCES Books(book_id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_loans_member FOREIGN KEY (member_id) REFERENCES Members(member_id)
        ON DELETE RESTRICT ON UPDATE CASCADE
);

-- ----------------------------------------------------------------------------
-- 2. DML: INSERT AUTHORS, CURATED BOOK CATALOG, MEMBERS & LOAN RECORDS
-- ----------------------------------------------------------------------------

INSERT INTO Authors (author_name, country) VALUES
('Kottarathil Sankunni / Folk Horror Anthology', 'India'),
('Sunil Parameswaran', 'India'),
('J. K. Rowling', 'United Kingdom'),
('Arthur Conan Doyle', 'United Kingdom'),
('J. R. R. Tolkien', 'United Kingdom'),
('Amish Tripathi', 'India'),
('Holly Jackson', 'United Kingdom'),
('Alex Michaelides', 'United Kingdom'),
('Akhil P Dharmajan', 'India'),
('T. D. Ramakrishnan', 'India'),
('Freida McFadden', 'United States');

INSERT INTO Books (title, genre, author_id, published_year, total_copies, available_copies) VALUES
-- Malayalam Horror, Mystery & Literary Fiction
('Rathri 12 Manik Shesham', 'Horror', 1, 2018, 4, 2),
('Ouija Board', 'Horror', 1, 2019, 3, 2),
('Anandabhadram', 'Magical Realism / Horror', 2, 2001, 5, 3),
('Ram C/O Anandhi', 'Romance / Drama', 9, 2020, 6, 4),
('Karuthachan', 'Horror / Folklore', 1, 2017, 3, 2),
('Francis Itty Cora', 'Historical Mystery', 10, 2009, 4, 3),

-- Harry Potter Series (All 7 Books)
('Harry Potter and the Philosopher''s Stone', 'Fantasy', 3, 1997, 6, 4),
('Harry Potter and the Chamber of Secrets', 'Fantasy', 3, 1998, 5, 4),
('Harry Potter and the Prisoner of Azkaban', 'Fantasy', 3, 1999, 5, 3),
('Harry Potter and the Goblet of Fire', 'Fantasy', 3, 2000, 5, 5),
('Harry Potter and the Order of the Phoenix', 'Fantasy', 3, 2003, 4, 3),
('Harry Potter and the Half-Blood Prince', 'Fantasy', 3, 2005, 4, 4),
('Harry Potter and the Deathly Hallows', 'Fantasy', 3, 2007, 6, 4),

-- Classic Detective & Epic Fantasy
('The Complete Sherlock Holmes', 'Detective Mystery', 4, 1892, 5, 3),
('The Lord of the Rings (Complete Trilogy)', 'High Fantasy', 5, 1954, 4, 3),

-- Shiva Trilogy by Amish Tripathi (All 3 Books)
('The Immortals of Meluha', 'Mythological Fiction', 6, 2010, 6, 4),
('The Secret of the Nagas', 'Mythological Fiction', 6, 2011, 5, 4),
('The Oath of the Vayuputras', 'Mythological Fiction', 6, 2013, 5, 5),

-- A Good Girl's Guide to Murder Series by Holly Jackson (All 3 Books)
('A Good Girl''s Guide to Murder', 'Crime Thriller', 7, 2019, 5, 3),
('Good Girl, Bad Blood', 'Crime Thriller', 7, 2020, 4, 3),
('As Good As Dead', 'Crime Thriller', 7, 2021, 4, 4),

-- Psychological Thrillers (Alex Michaelides & Freida McFadden)
('The Silent Patient', 'Psychological Thriller', 8, 2019, 6, 4),
('The Housemaid', 'Psychological Thriller', 11, 2022, 5, 3),
('The Housemaid''s Secret', 'Psychological Thriller', 11, 2023, 4, 3),
('Never Lie', 'Psychological Thriller', 11, 2022, 4, 4);

INSERT INTO Members (full_name, email, phone, membership_type, join_date) VALUES
('Swathy Sajeev', 'swathy.sajeev@example.com', '9847011223', 'Student', '2026-06-10'),
('Devika A', 'devika.a@example.com', '9847022334', 'Faculty', '2025-08-15'),
('Rasmi K', 'rasmik222@example.com', '9847033445', 'Student', '2026-07-01'),
('Jeevan S', 'jeevan.s@example.com', '9847044556', 'Public', '2026-01-20'),
('Salu S', 'salu.s@example.com', '9847055667', 'Student', '2026-09-05'),
('Vishnu Prasad S', 'vishnu.prsd@example.com', '9847066778', 'Student', '2026-10-12'),
('Reshma JR','reshmajr@example.com','9875662855','Faculty','2025-06-02');

INSERT INTO Book_Loans (book_id, member_id, issue_date, due_date, return_date, fine_amount) VALUES
(1, 1, '2026-11-01', '2026-11-15', '2026-11-14', 0.00),   -- Rathri 12 Manik Shesham
(4, 2, '2026-11-05', '2026-11-25', '2026-11-28', 30.00),  -- Ram C/O Anandhi (returned late)
(7, 1, '2026-11-18', '2026-12-02', '2026-12-01', 0.00),   -- Harry Potter 1
(22, 3, '2026-11-25', '2026-12-09', NULL, 0.00),          -- The Silent Patient (currently overdue)
(16, 4, '2026-11-28', '2026-12-12', NULL, 0.00),          -- The Immortals of Meluha (currently overdue)
(3, 5, '2026-12-10', '2026-12-24', NULL, 0.00),           -- Anandabhadram (active)
(19, 3, '2026-12-12', '2026-12-26', NULL, 0.00),          -- A Good Girl's Guide to Murder (active)
(23, 2, '2026-12-14', '2026-12-28', NULL, 0.00),          -- The Housemaid (active)
(14, 5, '2026-12-15', '2026-12-29', NULL, 0.00),          -- Sherlock Holmes (active)
(6, 1, '2026-10-10', '2026-10-24', '2026-10-29', 50.00),  -- Francis Itty Cora (returned late)
(1, 4, '2026-12-16', '2026-12-30', NULL, 0.00);           -- Rathri 12 Manik Shesham (active)

-- ----------------------------------------------------------------------------
-- 3. DQL & ANALYTICAL QUERIES (12 BUSINESS QUERIES)
-- ----------------------------------------------------------------------------

-- Q1. Complete Book Catalog with Author Name & Current Availability
SELECT b.book_id, b.title, a.author_name, b.genre, b.published_year, b.available_copies, b.total_copies
FROM Books b
INNER JOIN Authors a ON b.author_id = a.author_id
ORDER BY b.genre, b.title;

-- Q2. List all currently borrowed (unreturned) books with borrower contact info
SELECT l.loan_id, m.full_name AS borrower_name, m.phone, b.title AS book_title, l.issue_date, l.due_date
FROM Book_Loans l
INNER JOIN Members m ON l.member_id = m.member_id
INNER JOIN Books b ON l.book_id = b.book_id
WHERE l.return_date IS NULL
ORDER BY l.due_date ASC;

-- Q3. Identify overdue unreturned books as of today & calculate live fine (Rs. 10/day)
SELECT l.loan_id, m.full_name, m.email, b.title, l.due_date,
       DATEDIFF(CURDATE(), l.due_date) AS days_overdue,
       DATEDIFF(CURDATE(), l.due_date) * 10 AS estimated_fine_inr
FROM Book_Loans l
JOIN Members m ON l.member_id = m.member_id
JOIN Books b ON l.book_id = b.book_id
WHERE l.return_date IS NULL AND l.due_date < CURDATE();

-- Q4. Total books borrowed per member (including members with 0 loans using LEFT JOIN)
SELECT m.member_id, m.full_name, m.membership_type, COUNT(l.loan_id) AS total_books_borrowed
FROM Members m
LEFT JOIN Book_Loans l ON m.member_id = l.member_id
GROUP BY m.member_id, m.full_name, m.membership_type
ORDER BY total_books_borrowed DESC;

-- Q5. Most frequently borrowed books (HAVING clause)
SELECT b.title, a.author_name, COUNT(l.loan_id) AS times_borrowed
FROM Books b
JOIN Authors a ON b.author_id = a.author_id
JOIN Book_Loans l ON b.book_id = l.book_id
GROUP BY b.book_id, b.title, a.author_name
HAVING COUNT(l.loan_id) > 1
ORDER BY times_borrowed DESC;

-- Q6. Genre-wise library stock and available copies summary
SELECT genre,
       COUNT(book_id) AS total_titles,
       SUM(total_copies) AS total_stock,
       SUM(available_copies) AS currently_available
FROM Books
GROUP BY genre
ORDER BY total_stock DESC;

-- Q7. Total fine revenue collected grouped by membership type
SELECT m.membership_type, SUM(l.fine_amount) AS total_fine_collected_inr
FROM Book_Loans l
JOIN Members m ON l.member_id = m.member_id
GROUP BY m.membership_type;

-- Q8. Find all books that have NEVER been borrowed yet (Subquery)
SELECT book_id, title, genre
FROM Books
WHERE book_id NOT IN (SELECT DISTINCT book_id FROM Book_Loans);

-- Q9. Filter all Horror and Psychological Thriller titles available in stock
SELECT b.title, a.author_name, b.genre, b.available_copies
FROM Books b
JOIN Authors a ON b.author_id = a.author_id
WHERE b.genre IN ('Horror', 'Magical Realism / Horror', 'Horror / Folklore', 'Psychological Thriller')
  AND b.available_copies > 0;

-- Q10. Create a reusable VIEW for active library circulation
CREATE OR REPLACE VIEW Active_Library_Loans AS
SELECT l.loan_id, m.full_name AS member_name, m.membership_type, b.title AS book_title, l.issue_date, l.due_date
FROM Book_Loans l
JOIN Members m ON l.member_id = m.member_id
JOIN Books b ON l.book_id = b.book_id
WHERE l.return_date IS NULL;

SELECT * FROM Active_Library_Loans;

-- Q11. DML UPDATE: Process return of 'The Silent Patient' (loan_id = 4) and restock copy
UPDATE Book_Loans
SET return_date = CURDATE(), fine_amount = 130.00
WHERE loan_id = 4;

UPDATE Books
SET available_copies = available_copies + 1
WHERE book_id = 22;
-- Q12. Verify updated stock for 'The Silent Patient'
SELECT book_id, title, total_copies, available_copies FROM Books WHERE book_id = 22;