USE personal;

/* NAME BANG KIRIA ETANKI
DATE 30/12/26 */

CREATE VIEW CustomersWithOrders AS 
SELECT Customers.cust_id, cust_name, cust_address, cust_email, cust_state, cust_country, cust_contact, cust_city, cust_zip
FROM Customers, Orders
WHERE Customers.cust_id = Orders.cust_id
AND NOT order_num IS NULL;


/* CREATE VIEW OrderItemsExpanded AS
SELECT order_num,
 prod_id,
 quantity,
 item_price,
 quantity*item_price AS expanded_price
FROM OrderItems
ORDER BY order_num; */
-- this statement cannot run because views do not support the use of order by so inorder to run it remove the order by

CREATE VIEW OrderItemsExpanded AS
SELECT order_num,
 prod_id,
 quantity,
 item_price,
 quantity*item_price AS expanded_price
FROM OrderItems;


SELECT * FROM Customers;