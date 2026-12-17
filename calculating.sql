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

