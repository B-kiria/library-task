USE personal;

/* NAME BANG KIRIA ETANKI 
DATE 22/12/2026*/

SELECT cust_id, cust_name, UPPER(Concat(LEFT(cust_contact, 2), LEFT(cust_city, 3)))
AS user_login
FROM Customers;


SELECT order_num, order_date
FROM Orders
WHERE order_date BETWEEN '2020-01-01' AND '2020-01-31'
ORDER BY order_date; 