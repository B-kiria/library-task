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
