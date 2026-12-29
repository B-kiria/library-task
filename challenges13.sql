USE personal;

/*NAME BANG KIRIA
DATE 29/12/26 */

SELECT prod_id, quantity
FROM OrderItems
WHERE quantity = 100
UNION
SELECT prod_id, quantity
FROM OrderItems
WHERE prod_id = 'BNBG%'
ORDER BY prod_id;


SELECT prod_id, quantity
FROM OrderItems
WHERE quantity = 100 OR prod_id = 'BNBG%'
ORDER BY prod_id;

SELECT prod_name, cust_name
FROM Products, Customers
UNION
SELECT prod_name, cust_name
FROM Products, Customers;



-- There cannot be two order by statements we can have only one after the two select statements
/* SELECT cust_name, cust_contact, cust_email
FROM Customers
WHERE cust_state = 'MI'
ORDER BY cust_name;
UNION
SELECT cust_name, cust_contact, cust_email
FROM Customers
WHERE cust_state = 'IL'ORDER BY cust_name; */
SELECT cust_name, cust_contact, cust_email
FROM Customers
WHERE cust_state = 'MI'
UNION
SELECT cust_name, cust_contact, cust_email
FROM Customers
WHERE cust_state = 'IL' ORDER BY cust_name;

