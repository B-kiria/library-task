USE library;
-- 1
SELECT title
FROM books;

-- 2
SELECT full_name, city
FROM members;

-- 3
SELECT book_id, title, publication_year
FROM books;

-- 4
SELECT * FROM loans;

-- 5
SELECT DISTINCT publication_year 
FROM books;

-- 6
SELECT DISTINCT full_name
FROM members;

-- 7
SELECT DISTINCT member_id
FROM loans; 

-- 8
SELECT DISTINCT member_id, book_id
FROM loans;

-- 9
SELECT title
FROM books
LIMIT 3;

-- 10
SELECT title
FROM books
LIMIT 3 OFFSET 3;

-- 11
SELECT title
FROM books
LIMIT 3 OFFSET 6;

-- 12
SELECT title
FROM books
LIMIT 4 OFFSET 2;

