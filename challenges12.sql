USE personal;

/* NAME BANG KIRIA 
DATE 28/12/26 */

SELECT Customers.cust_name, Orders.order_num
FROM Customers
INNER JOIN Orders ON Customers.cust_id = Orders.cust_id;

SELECT Customers.cust_name, Orders.order_num
FROM Customers
LEFT OUTER JOIN Orders ON Customers.cust_id = Orders.cust_id;

SELECT Products.prod_name, OrderItems.order_num
FROM Products
LEFT OUTER JOIN OrderItems ON Products.prod_id = OrderItems.prod_id
ORDER BY Products.prod_name;

SELECT Products.prod_name,
       COUNT(OrderItems.order_num) AS number_of_orders
FROM Products
LEFT OUTER JOIN OrderItems ON Products.prod_id = OrderItems.prod_id
GROUP BY  Products.prod_name
ORDER BY Products.prod_name;

SELECT Vendors.vend_id,
       COUNT(Products.prod_id) AS number_of_products
FROM Vendors
LEFT OUTER JOIN Products ON Vendors.vend_id = Products.vend_id
GROUP BY Vendors.vend_id
ORDER BY Vendors.vend_id;