-- queries.sql

-- 1. Find all overdue books (assuming 14 days loan period and today is '2024-08-01')
SELECT b.title, m.name, l.loan_date
FROM Loans l
JOIN Books b ON l.book_id = b.book_id
JOIN Members m ON l.member_id = m.member_id
WHERE l.return_date IS NULL AND l.loan_date < DATE('2024-08-01', '-14 days');

-- 2. Find most borrowed book
SELECT b.title, COUNT(*) AS borrow_count
FROM Loans l
JOIN Books b ON l.book_id = b.book_id
GROUP BY b.title
ORDER BY borrow_count DESC
LIMIT 1;

-- 3. List active members (who borrowed at least 1 book)
SELECT DISTINCT m.name, m.email
FROM Members m
JOIN Loans l ON m.member_id = l.member_id;

-- 4. Count books by genre
SELECT genre, COUNT(*) AS total_books
FROM Books
GROUP BY genre;

-- 5. List books not currently on loan
SELECT b.title
FROM Books b
WHERE b.book_id NOT IN (SELECT book_id FROM Loans WHERE return_date IS NULL);
