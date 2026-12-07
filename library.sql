DROP DATABASE IF EXISTS library;
CREATE DATABASE library;
USE library;
CREATE TABLE members (
member_id INT NOT NULL PRIMARY KEY,
full_name VARCHAR(50) NOT NULL,
city VARCHAR(30) NOT NULL
);
CREATE TABLE books (
book_id INT NOT NULL PRIMARY KEY,
title VARCHAR(80) NOT NULL,
publication_year INT NOT NULL
);
CREATE TABLE loans (
member_id INT NOT NULL,
book_id INT NOT NULL,
loan_date DATE NOT NULL,
return_date DATE,
PRIMARY KEY (member_id, book_id, loan_date)
);

INSERT INTO members VALUES (1, 'Amina Njoya', 'Douala');
INSERT INTO members VALUES (2, 'Paul Mbarga', 'Yaounde');
INSERT INTO members VALUES (3, 'Grace Tabi', 'Buea');
INSERT INTO members VALUES (4, 'Paul Mbarga', 'Bamenda');

INSERT INTO books VALUES (101, 'The River Market', 2015);
INSERT INTO books VALUES (102, 'Counting Stars', 2019);
INSERT INTO books VALUES (103, 'Practical Gardening', 2012);

INSERT INTO loans VALUES (1, 101, '2026-09-01', '2026-09-10');
INSERT INTO loans VALUES (2, 102, '2026-09-03', '2026-09-15');
INSERT INTO loans VALUES (3, 103, '2026-09-05', NULL);
INSERT INTO loans VALUES (4, 101, '2026-09-12', '2026-09-20');
INSERT INTO loans VALUES (1, 101, '2026-09-02', NULL);

SELECT*FROM members;
SELECT*FROM books;
SELECT*FROM loans;



