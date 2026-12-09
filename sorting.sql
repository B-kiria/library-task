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