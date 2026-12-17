USE library;

/* NAME BANG KIRIA
DATE 17/12/2026 */

SELECT  book_id AS id, title AS book_name, publication_year AS published
FROM books
ORDER BY title;

SELECT book_id, publication_year, (2026-publication_year) * 0.9 AS age_score
FROM books
ORDER BY book_id;

SELECT Concat(full_name, ' (', city, ')') AS member_title
FROM members
ORDER BY full_name;

SELECT Concat(RTRIM(full_name), ' (', RTRIM(city), ')') AS member_title
FROM members
ORDER BY full_name;

SELECT title, 2026-publication_year AS book_age
FROM books
WHERE (2026-publication_year) >10 
ORDER BY book_age DESC, title;

SELECT Concat('Memeber ', member_id, ' (', full_name, ', ', city, ')') AS borrower_card
FROM members
ORDER BY member_id;

/* SELECT title + ' (' + publication_year + ')' AS book_laber
FROM books; */
-- mysql does not support that format of concatination
SELECT Concat(title, ' (', publication_year, ')') AS book_laber
FROM books; 

/* SELECT title, 2026-publication_year AS book age
FROM books; */
-- the name for the alias should be joinded with an underscore it cannot take two seperate characters
SELECT title, 2026-publication_year AS book_age
FROM books;

/* SELECT title, 2026-publication_year AS book_age
FROM books
WHERE book_age > 10; */
-- error 1054
-- calculated fields cannot be used everywhere in the code
SELECT title, 2026-publication_year AS book_age
FROM books
WHERE (2026-publication_year) > 10;

/* SELECT title, 2026-publication_year*2 AS double_age
FROM books
ORDER BY title; */
-- there is no use of paranthesis here so the different operators are treated as one
SELECT title, (2026-publication_year)*2 AS double_age
FROM books
ORDER BY title;



