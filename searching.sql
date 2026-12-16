USE library;

-- 1
SELECT title
FROM books
WHERE title LIKE 'The%';

-- 2
SELECT full_name
FROM members
WHERE full_name LIKE 'Paul%';

-- 3
SELECT city
FROM members
WHERE city LIKE '%a';

-- 4
SELECT title
FROM books
WHERE title LIKE '%Market%';

-- 5
SELECT title
FROM books
WHERE title LIKE '%ing%';

-- 6
SELECT title
FROM books
WHERE title LIKE 'M%s';

-- 7
SELECT title
FROM books
WHERE title LIKE '%o%';

