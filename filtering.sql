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