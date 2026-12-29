USE personal;

/* NAME BANG KIRIA 
DATE 29/12/26 */


UPDATE Vendors
SET vend_state = UPPER(vend_state)
WHERE Vend_country = 'USA';

UPDATE Customers
SET cust_state = UPPER(cust_state)
WHERE cust_country = 'USA';


DELETE FROM Customers
WHERE cust_id = 330084;

SELECT  cust_email
FROM Customers
WHERE cust_id = 330084;