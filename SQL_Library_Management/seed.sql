-- seed.sql
INSERT INTO Books VALUES
(1, 'The Great Gatsby', 'F. Scott Fitzgerald', 'Fiction', 1925),
(2, '1984', 'George Orwell', 'Dystopian', 1949),
(3, 'To Kill a Mockingbird', 'Harper Lee', 'Fiction', 1960);

INSERT INTO Members VALUES
(1, 'Alice Johnson', 'alice@example.com', '2023-01-15'),
(2, 'Bob Smith', 'bob@example.com', '2023-03-20');

INSERT INTO Loans VALUES
(1, 1, 1, '2024-07-01', '2024-07-15'),
(2, 2, 2, '2024-07-05', NULL),
(3, 3, 1, '2024-07-10', '2024-07-25');
