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

-- 8
SELECT full_name
FROM members
WHERE full_name LIKE 'Paul M_arga';

-- 9
SELECT city
FROM members
WHERE city LIKE '_uea';

-- 10
SELECT title
FROM books
WHERE title LIKE 'Night _rain';

-- 11
SELECT city 
FROM members
WHERE city LIKE '______';

-- 12
SELECT title
FROM books
WHERE title LIKE '_____ _____';

-- 13
SELECT full_name, city
FROM members
WHERE full_name LIKE 'Paul%'
AND city LIKE '%d_'; 

-- 14
SELECT title
FROM books
WHERE title NOT LIKE 'The%';

-- 15
SELECT full_name
FROM members
WHERE full_name NOT LIKE '%Paul%';

-- 16
SELECT full_name 
FROM members
WHERE NOT full_name LIKE '%Paul%';

-- 17
SELECT title
FROM books
WHERE title NOT LIKE '%Garden%'
AND title NOT LIKE '%Market%';

-- 18
SELECT title
FROM books
WHERE title LIKE '%Market%'
AND book_id > 101;

-- 19
SELECT title, publication_year
FROM books
WHERE title LIKE '%Market%'
AND publication_year = 2015;

-- 20
SELECT title
FROM books
WHERE title LIKE 'N%'
OR title LIKE 'L%'; 

-- 21
SELECT full_name, city
FROM members
WHERE city LIKE 'B%' OR city LIKE 'D%';

-- 22
SELECT full_name, city
FROM members
WHERE city LIKE 'B%' OR city LIKE 'Y%'
AND full_name LIKE 'Paul%';

-- 23
SELECT full_name, city
FROM members
WHERE (city LIKE 'B%' OR city LIKE 'Y%')
AND full_name LIKE 'Paul%';

-- 24
SELECT title
FROM books
WHERE title LIKE '%The%'
AND (publication_year = 2015 OR publication_year = 2021);

-- 25
SELECT title, publication_year
FROM books
WHERE title LIKE '%a%'
ORDER BY title ASC;

-- 26
SELECT title
FROM books
WHERE title LIKE 'The%'
ORDER BY title DESC;

-- 27
SELECT title
FROM books
WHERE title LIKE '%e%'
ORDER BY title ASC
LIMIT 3;

-- 28
SELECT title
FROM books
WHERE title LIKE '%r%'
ORDER BY title
LIMIT 2 OFFSET 2;

-- 29
SELECT DISTINCT city
FROM members
WHERE city LIKE '%a';

-- 30
SELECT DISTINCT full_name
FROM members
WHERE full_name LIKE 'P%';

-- 31
SELECT DISTINCT publication_year
FROM books
WHERE title LIKE '%Garden%';

-- 32
SELECT title
FROM books
WHERE title LIKE '%Garden%';

-- 33
SELECT full_name 
FROM members
WHERE full_name LIKE '%Tabi';

-- 34
SELECT full_name
FROM members
WHERE full_name LIKE '%_ M%';

-- 35
SELECT title
FROM books
WHERE title LIKE 'Night%Train';

-- 36
SELECT title
FROM books
WHERE title LIKE '%Market%'
AND NOT title LIKE 'The%';

-- 37
SELECT title
FROM books
WHERE title LIKE 'C%'
OR title LIKE 'G%'
OR title LIKE 'L%'
OR title LIKE 'M%';

-- 38
SELECT * FROM books
WHERE title LIKE '%';
-- prediction:8
-- actual: 8


-- 39
SELECT * FROM books
WHERE title LIKE 'The%';
-- prediction: 2
-- actual: 2

-- 40 
SELECT * FROM books
WHERE title LIKE '[TC]%';
-- prediction: 1
-- actual:0

-- 41
SELECT * FROM members
WHERE city LIKE 'Douala_';
-- prediction:0
-- actual:0

