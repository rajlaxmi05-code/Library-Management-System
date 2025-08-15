# Library Management System - SQL Solution

## Problem Statement
A library wants to manage books, members, and loans using an SQL-based solution. The system should store information about books, library members, and their borrowing activity. 

## Database Structure
- **Books**: stores details of all books.
- **Members**: stores member information.
- **Loans**: stores borrowing records.

## Features Implemented
- Adding new books and members.
- Recording book loans and returns.
- Tracking overdue books.
- Finding most borrowed books.
- Listing active members.

## How to Run
1. Execute `schema.sql` to create the database structure.
2. Execute `seed.sql` to insert sample data.
3. Run `queries.sql` to see example solutions.

## ER Diagram
Books( book_id PK, title, author, genre, published_year )
Members( member_id PK, name, email, join_date )
Loans( loan_id PK, book_id FK, member_id FK, loan_date, return_date )

**Relationships:**
- One member can borrow many books.
- One book can be borrowed many times.

## Example Queries
- Find overdue books.
- Get most borrowed book.
- Find active members.

---
**Author:** Rajlaxmi Lagad
