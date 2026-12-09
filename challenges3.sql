USE library;

SELECT full_name
FROM members
ORDER BY full_name DESC;

SELECT member_id, book_id
FROM loans 
ORDER BY member_id, loan_date DESC;

SELECT publication_year, title
FROM books
ORDER BY publication_year DESC, title DESC;

/* SELECT title,
FROM books
ORDER title DESC; */
/* The comma beside the select title statement should not be there, and the order clause has no by beside it so order has been 
determined but the BY statement remains */

-- it can be corrected by 
SELECT title
FROM books
ORDER BY title DESC;

