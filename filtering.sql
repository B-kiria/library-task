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

-- 9
SELECT book_id, title, publication_year 
FROM books
WHERE publication_year BETWEEN 2015 AND 2019;

-- 10
SELECT member_id, book_id, loan_date
FROM loans
WHERE loan_date BETWEEN '2026-09-10' AND '2026-10-31';

-- 11
SELECT member_id, book_id, return_date
FROM loans
WHERE return_date BETWEEN '2026-09-10' AND '2026-09-20';

-- 12
SELECT member_id, book_id, loan_date
FROM loans
WHERE return_date IS NULL;

-- 13
SELECT title
FROM books
WHERE publication_year IS NULL;

-- 14
SELECT member_id, book_id, loan_date
FROM loans
WHERE member_id = 2 AND return_date IS NULL;

-- 15
SELECT * FROM loans
WHERE member_id = 1 AND book_id = 101;

-- 16
SELECT title, publication_year
FROM books
WHERE publication_year = 2012 OR publication_year = 2021;

-- 17
SELECT member_id, book_id, loan_date
FROM loans
WHERE loan_date >= '2026-10-01' AND return_date IS NULL;

-- 18
SELECT * FROM loans
WHERE member_id = 1 OR member_id = 2 
AND return_date IS NULL;

-- 19
SELECT * FROM loans
WHERE (member_id = 1 OR member_id = 2)
AND return_date IS NULL;
/* Number 18 is not enclosed in paranthesis and ouputs a member whose return date is not null 
while number 19 is enclosed and does not produce any return date which is not null */

-- 20
SELECT full_name, city
FROM members
WHERE city IN ('Douala', 'Buea', 'Bamenda');

-- 21
SELECT book_id, title
FROM books
WHERE book_id IN (101, 103, 105, 107);

-- 22
SELECT full_name, city
FROM members
WHERE NOT city = 'DOUALA';

-- 23
SELECT title, publication_year
FROM books
WHERE NOT publication_year IN (2012, 2015);

-- 24
SELECT member_id, book_id, loan_date, return_date
FROM loans
WHERE return_date IS NULL
AND member_id IN (1, 3);

-- 25
SELECT * FROM loans
WHERE NOT return_date IS NULL;

-- 26
SELECT member_id, book_id, return_date
FROM loans
WHERE return_date <> '2026-09-10';

-- 27
SELECT member_id, book_id
FROM loans
WHERE return_date IS NULL 
AND loan_date < '2026-10-01';

-- 28
SELECT title
FROM books
WHERE publication_year IN (2015,2019);

-- 29
SELECT *
FROM loans
WHERE member_id IN (2, 4) AND loan_date 
AND loan_date >= '2026-10-01'
AND loan_date < '2026-11-01'
AND return_date IS NOT NULL;

-- 30
SELECT title, publication_year
FROM books
WHERE publication_year < 2015 OR publication_year > 2019;

-- 31
SELECT full_name, city
FROM members
WHERE NOT city IN ('Douala', 'Yaounde');

-- 32
SELECT *
FROM loans
WHERE NOT member_id = 1
AND return_date IS NULL;

-- 33
SELECT * FROM loans
WHERE return_date = '2026-09-15' OR return_date < '2026-09-15';

-- 34
SELECT * FROM loans
WHERE book_id IN (101, 102)
AND loan_date < '2026-10-01'
AND return_date IS NOT NULL;

-- 35
SELECT title, publication_year
FROM books
WHERE publication_year > 2012
ORDER BY publication_year DESC, title ASC;

-- 36
SELECT title, publication_year
FROM books
WHERE publication_year > 2012
ORDER BY publication_year DESC, title
LIMIT 2;

-- 37
SELECT member_id, book_id, loan_date
FROM loans
WHERE return_date IS NULL
ORDER BY loan_date DESC;

-- 38
SELECT title
FROM books
WHERE publication_year >= 2015
ORDER BY title ASC
LIMIT 2 OFFSET 2;

-- 39
SELECT DISTINCT member_id
FROM loans
WHERE return_date IS NULL;

-- 40
SELECT DISTINCT book_id
FROM loans
WHERE member_id IN (1, 2);

-- 41
SELECT DISTINCT publication_year
FROM books
WHERE NOT publication_year = 2012;

-- 42
SELECT * FROM books
WHERE publication_year > 2015 AND publication_year < 2021;
-- prediction: 2
-- Actual:2

-- 43
SELECT * FROM loans
WHERE return_date IS NULL OR loan_date < '2026-09-05';
-- Prediction:7
-- Actual: 7


-- 44
SELECT * FROM members
WHERE NOT city IN ('Douala', 'Yaounde');
-- Predictions:2
-- Actual: 2

-- 45
SELECT * FROM books
WHERE publication_year BETWEEN 2012 AND 2015 AND book_id <> 103;
-- Prediction:3
-- Actual:3

-- 46
SELECT * FROM loans
WHERE loan_date > '2026-9-01' AND loan_date < '2026-10-01';

-- 47
SELECT * FROM loans
WHERE member_id = 3;

-- 48
SELECT member_id, loan_date
FROM loans
WHERE return_date IS NULL
AND book_id = 102;

-- 49
SELECT * FROM loans
WHERE NOT return_date IS NULL
AND book_id = 101;

-- 50
SELECT * FROM loans
WHERE loan_date > '2026-10-08';

-- 51
SELECT * FROM loans
WHERE (loan_date = '2026-09-12' OR loan_date <  '2026-09-12') OR 
(return_date = '2026-10-12' OR return_date > '2026-10-12');

-- 52
SELECT * FROM loans
WHERE member_id IN (1,2,3)
AND book_id != 101;

-- 53
SELECT * FROM loans
WHERE member_id = 4 OR book_id = 105;

-- 54
SELECT * FROM loans
WHERE NOT member_id IN (1,2)
AND return_date IS NULL;
