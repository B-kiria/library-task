USE library;

-- 1
SELECT title 
FROM books
ORDER BY title;

-- 2
SELECT title
FROM books
ORDER BY title DESC;

-- 3
SELECT title
FROM books
ORDER BY book_id;

-- 4
SELECT title, publication_year
FROM books
ORDER BY publication_year ASC, title ASC;

-- 5
SELECT title, publication_year
FROM books
ORDER BY publication_year DESC, title ASC;

-- 6
SELECT full_name, city
FROM members
ORDER BY city DESC;

-- 7
SELECT book_id, publication_year, title
FROM books
ORDER BY 2, 3;

-- 8
SELECT full_name, city
FROM members
ORDER BY 1, 2;

-- 9
SELECT title, publication_year
FROM books
ORDER BY publication_year DESC, title
LIMIT 3;

-- 10
SELECT member_id, book_id, loan_date
FROM loans
ORDER BY loan_date DESC;