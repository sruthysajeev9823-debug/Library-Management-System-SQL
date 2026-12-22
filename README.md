# Library Management System (MySQL Relational Database)
An SQL Project on Creating Library Management System

A normalized relational database built in **MySQL** to manage library books, authors, member registrations, book loans, stock availability, and overdue fine calculations.

## Database Architecture & ER Diagram
The database (`library_management_db`) is structured into **4 normalized tables** connected via Primary Keys (`PK`) and Foreign Keys (`FK`):
1. **`Authors`**: Stores author metadata (`author_id`, `author_name`, `country`).
2. **`Books`**: Catalogs 25 titles across Malayalam literature, Horror, Fantasy, Detective Mystery, and Psychological Thrillers (`book_id`, `title`, `genre`, `author_id`, `published_year`, `total_copies`, `available_copies`).
3. **`Members`**: Tracks Student, Faculty, and Public members (`member_id`, `full_name`, `email`, `phone`, `membership_type`, `join_date`).
4. **`Book_Loans`**: Records book issues, due dates, return dates, and late fines (`loan_id`, `book_id`, `member_id`, `issue_date`, `due_date`, `return_date`, `fine_amount`).

![ER Diagram](er_diagram.png)

## SQL Features Implemented
- **DDL & Integrity Constraints**: `PRIMARY KEY`, `FOREIGN KEY` (`ON UPDATE CASCADE`), `UNIQUE`, `ENUM`, `CHECK`, and `DEFAULT`.
- **Joins & Subqueries**: `INNER JOIN`, `LEFT JOIN`, and `NOT IN` subqueries to audit unborrowed inventory.
- **Aggregations & Date Logic**: `GROUP BY`, `HAVING`, `SUM`, `COUNT`, and `DATEDIFF(CURDATE(), due_date)` for real-time overdue fine tracking.
- **Database Views & DML Updates**: `Active_Library_Loans` view and transactional return updates (`UPDATE`).

## How to Run
1. Open **MySQL Workbench** and load `library_management_system.sql`.
2. Execute the script (`Ctrl + Shift + Enter`) to create the schema, insert records, and run all 12 analytical queries.
3. View the schema via **Database → Reverse Engineer** (`Ctrl + R`).
