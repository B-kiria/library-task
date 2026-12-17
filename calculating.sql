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


-- 