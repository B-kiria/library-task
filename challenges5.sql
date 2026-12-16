USE library;
/* NAME: BANG KIRIA
DATE: 2026-12-16 */

SELECT title, publication_year
FROM books
WHERE title LIKE '%Garden%';

SELECT title, publication_year
FROM books
WHERE title NOT LIKE '%Garden%';

SELECT title
FROM books
WHERE title LIKE '%Garden%'
AND title LIKE '%ing%';

SELECT title
FROM books
WHERE title LIKE '%Garden%Birds%';

SELECT title
FROM books
WHERE title LIKE '%Birds%Garden%';
-- zero rows were gotten

SELECT member_id
FROM members
WHERE full_name LIKE 'Paul%'
AND city LIKE 'B%';

/* SELECT title
FROM books
WHERE title = '%Garden%'; 
afther the title in the where clause we should have a LIKE statement */
SELECT title 
FROM books
WHERE title LIKE '%Garden%'; 

/* SELECT full_name
FROM members
WHERE full_name LIKE Paul%;
the Paul in the LIKE statement does not have single quotes */
SELECT full_name
FROM members
WHERE full_name LIKE 'Paul%'; 

/* SELECT title
FROM books
WHERE title LIKE '[TC]%';
it returns no rows
*/
/* Mysql does not support the [] it treats them like
ordinary characters */
SELECT title
FROM books
WHERE title LIKE 'T%'
OR title LIKE 'C%';

/* SELECT full_name, city
FROM members
WHERE city LIKE 'B%' OR city LIKE 'Y%' AND full_name LIKE 'Paul%'; */
-- there are no paranthesis to seperate the different operators so they are considered as one
SELECT full_name, city
FROM members
WHERE (city LIKE 'B%' OR city LIKE 'Y%') 
AND full_name LIKE 'Paul%';
