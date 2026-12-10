/* BANG KIRIA  10/12/2026 */

USE library;
-- 2
SELECT book_id, title
FROM books
WHERE publication_year = 2015;

-- 3
SELECT book_id, title 
FROM books
WHERE publication_year >= 2019;

-- 4
SELECT DISTINCT book_id
FROM loans
WHERE loan_date >= '2026-10-01'
ORDER BY book_id;

-- 5
SELECT title, publication_year
FROM books 
WHERE publication_year BETWEEN 2012 AND 2015
ORDER BY publication_year, title;

-- 6
SELECT member_id
FROM members
WHERE full_name = 'Paul Mbarga' AND city = 'Bamenda'
ORDER BY  full_name, city;

-- 7
SELECT member_id, book_id, loan_date
FROM loans
WHERE book_id IN (101,102,103)
AND loan_date >= '2026-10-01';

SELECT member_id, book_id, loan_date
FROM loans
WHERE (book_id = 101 OR book_id = 102 OR book_id = 103)
AND loan_date >= '2026-10-01';

-- 8
SELECT title, publication_year
FROM books 
WHERE publication_year >= 2012 AND publication_year <= 2015
ORDER BY publication_year, title;

-- 9
/* the order by statement must never appear before the WHERE clause thats 
what causes the error*/
SELECT title
FROM books
WHERE publication_year = 2019 and book_id = 104
ORDER BY title;

-- 10
SELECT member_id, book_id
FROM loans
WHERE return_date = NULL;
/* The null statement cannot just be written with an equal to sign
it must be written with IS */
SELECT member_id, book_id
FROM loans
WHERE return_date IS NULL;

-- 11
/* The IN statement must be written with brackets to 
enclose the arguments it takes */
SELECT full_name, city
FROM members
WHERE city IN ('Douala', 'Buea', 'Bamenda');

-- 12
/* when writing the betweeen statement you must make use of 
the AND statemnt to seperate the different arguments */
SELECT title
FROM books
WHERE publication_year BETWEEN 2015 AND 2019;

-- 13
/* The different operations must be seperated with paranthesis
the code is running it as one */
SELECT *
FROM loans
WHERE (member_id = 1 OR member_id = 2)
AND book_id = 101;

