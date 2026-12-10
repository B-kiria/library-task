USE library;

-- 1
SELECT title, publication_year
FROM books
WHERE publication_year = 2019;

-- 2
SELECT title, publication_year
FROM books
WHERE publication_year > 2015;

-- 3
SELECT title, publication_year
FROM books
WHERE publication_year <= 2015;

-- 4
SELECT full_name
FROM members
WHERE city = 'Buea';

-- 5
SELECT full_name, city
FROM members
WHERE city <> 'Douala';

-- 6
SELECT member_id, full_name
FROM members
WHERE full_name != 'Paul Mbarga';

-- 7
SELECT * FROM loans
WHERE member_id = 1;

-- 8
SELECT * FROM loans
WHERE book_id = 101;

-- 9
SELECT book_id, title, publication_year 
FROM books
WHERE publication_year BETWEEN 2015 AND 2019;

-- 10
SELECT member_id, book_id, loan_date
FROM loans
WHERE loan_date BETWEEN '2026-09-10' AND '2026-10-31';

-- 11
SELECT member_id, book_id, return_date
FROM loans
WHERE return_date BETWEEN '2026-09-10' AND '2026-09-20';

-- 12
SELECT member_id, book_id, loan_date
FROM loans
WHERE return_date IS NULL;

-- 13
SELECT title
FROM books
WHERE publication_year IS NULL;

