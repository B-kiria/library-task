USE library;
INSERT INTO members VALUES (1, 'John Ayuk', 'Limbe');
-- Error Code: 1062. Duplicate entry '1' for key 'members.PRIMARY'
-- the code fails because a member with id 1 already exists
INSERT INTO members VALUES (NULL, 'John Ayuk', 'Limbe');
-- Error Code: 1048. Column 'member_id' cannot be null
-- the code fails because member_id is a primary key and was defined not null so it cannot accept and empty value
INSERT INTO books VALUES (104, 'Night Train', 'twenty');
-- Error Code: 1366. Incorrect integer value: 'twenty' for column 'publication_year' at row 1
-- the publication year was defined to take in integers but twenty is a text 
INSERT INTO loans VALUES (1, 101, '2026-09-01', NULL);
-- Error Code: 1062. Duplicate entry '1-101-2026-09-01' for key 'loans.PRIMARY'
-- there is already an entry with thesame member_id, loan_date and book_id


