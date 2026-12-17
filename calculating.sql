USE library;

-- 1
SELECT title, publication_year, 2026-publication_year AS book_age
FROM books
ORDER BY title;

-- 2
SELECT title, publication_year+10 AS next_edition
FROM books
ORDER BY title;

-- 3
SELECT book_id, title, book_id-100 AS shelf_no
FROM books
ORDER BY book_id;

-- 4
SELECT title, (2026-publication_year)/2 AS half_age
FROM books
ORDER BY title;

-- 5
SELECT title, (2026-publication_year)*12 AS age_in_months
FROM books
ORDER BY title;

-- 6
SELECT title, (2026-publication_year)*2 AS twice_age
FROM books
ORDER BY title;

-- 7
SELECT title, 2026-publication_year*2 AS twice_age
FROM books
ORDER BY title;

-- 8
SELECT Concat(title, ' (', publication_year, ')') AS book_label
FROM books
ORDER BY  title;

-- 9
SELECT Concat(full_name, ' - ', city ) AS member_label
FROM members
ORDER BY  member_id;

-- 10
SELECT Concat(member_id, ' - ', book_id, ' - ', loan_date ) AS loan_code
FROM loans
ORDER BY  loan_date, member_id;

-- 11
SELECT Concat(city, ' , ' , 'Cameroon') AS location
FROM members
ORDER BY  city;

-- 12
SELECT Concat('Book',  book_id, ': ', title) AS book_tag
FROM books
ORDER BY  book_id;

-- 13
SELECT Concat(RTRIM(full_name), ' of ', RTRIM(city) ) AS member_home
FROM members
ORDER BY  full_name, city;

-- 14
SELECT book_id AS id, title AS book_title, publication_year AS published
FROM books
ORDER BY  book_title;

-- 15
SELECT full_name AS name, city AS home_city
FROM members
ORDER BY home_city;

-- 16
SELECT member_id AS borrower, book_id AS book, loan_date AS borrowed_on,
return_date AS returned_on
FROM loans
ORDER BY borrowed_on DESC;

-- 17
SELECT title, 2026-publication_year AS book_age
FROM books
ORDER BY book_age DESC, title;

-- 18
SELECT title, publication_year+10 AS next_edition
FROM books
ORDER BY next_edition DESC, title;

-- 19
SELECT 2026 - 2015 AS years_passed;

-- 20
SELECT Concat('Mini', ' Task', ' 6') AS task_name;

-- 21
SELECT title, 2026-publication_year AS book_age
FROM books
WHERE (2026-publication_year) > 10;

-- 22
SELECT title, 2026-publication_year AS book_age
FROM books
WHERE (2026-publication_year) BETWEEN 6 AND 10;

-- 23
SELECT title, publication_year+10 AS next_edition
FROM books
WHERE (publication_year+10) > 2030;

-- 24
SELECT Concat(full_name, ' - ', city) AS member_label
FROM members
WHERE city IN ('Douala', 'Buea');

-- 25
SELECT Concat('Book ', book_id, ': ', title) AS book_tag
FROM books
WHERE publication_year IN (2012,2015); 

-- 26
SELECT Concat(member_id, ' - ', book_id, ' - ', loan_date ) AS loan_code
FROM loans
WHERE return_date IS NULL;

-- 27
SELECT title, 2026-publication_year AS book_age
FROM books
WHERE title LIKE '%Market%';

-- 28
SELECT DISTINCT 2026-publication_year AS book_age
FROM books;

-- 29
SELECT 2026-2015*2;
-- Prediction: -2004
-- Actual: -2004

-- 30
SELECT (2026-2015)*2;
-- Prediction: 22
-- Actual: 22

-- 31
SELECT Concat('Book ', 101);
-- Prediction: Book 101
-- Actual: Book 101

-- 32
SELECT title, publication_year + 1
FROM books
WHERE publication_year + 1 = 2016;
-- Prediction: 2
-- Actual: 2
 
 -- 33
 SELECT Concat(title, ', ', publication_year) AS catalogue_line
 FROM books
 ORDER BY title;
 
 -- 34
 SELECT title, 2030-publication_year AS age_2030
 FROM books
 ORDER BY age_2030 DESC, title;
 
 -- 35
 SELECT Concat(full_name, ' [', city, '] ') AS member_card
 FROM members
 ORDER BY full_name, city;
 
 -- 36
 SELECT Concat('M', member_id, '  B', book_id) AS loan_ref
 FROM loans
 WHERE return_date IS NULL
 ORDER BY member_id, book_id;
 
 -- 37
 SELECT title, publication_year, 2030-publication_year AS year_to_2030
 FROM books
 ORDER BY year_to_2030 DESC, title
 LIMIT 3;
 
 -- 38
 SELECT Concat(title, ' (', publication_year, ')') AS book_info
 FROM books
 WHERE title LIKE 'The%';
 
 -- 39
 SELECT Concat(city, ': ', full_name) AS member_city
 FROM members
 WHERE NOT city = 'Douala';
 
 
 