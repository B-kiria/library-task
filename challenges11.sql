USE personal;

/* NAME BANG KIRIA
DATE 28/12/26 */

SELECT cust_name, order_num
FROM Customers, Orders
WHERE Customers.cust_id = Orders.cust_id;

SELECT cust_name, order_num
FROM Customers
INNER JOIN Orders ON Customers.cust_id = Orders.cust_id;

SELECT cust_name, order_num,
       (SELECT SUM(item_price)
       FROM OrderItems
       WHERE OrderItems.order_num = Orders.order_num) AS OrderTotal
FROM Customers, Orders
WHERE Customers.cust_id = Orders.cust_id;

SELECT order_date
FROM Orders, OrderItems
WHERE Orders.order_num = OrderItems.order_num
AND prod_id = 'BR01'
ORDER BY order_date;

SELECT order_date
FROM Orders
 INNER JOIN OrderItems ON Orders.order_num = OrderItems.order_num
AND prod_id = 'BR01'
ORDER BY order_date;

SELECT cust_email
FROM Customers
INNER JOIN Orders ON Customers.cust_id = Orders.cust_id
INNER JOIN OrderItems ON OrderItems.order_num = Orders.order_num
WHERE prod_id = 'BR01';


SELECT Customers.cust_name,
       SUM(OrderItems.item_price * OrderItems.quantity) AS total_price
FROM Customers
INNER JOIN Orders
    ON Customers.cust_id = Orders.cust_id
INNER JOIN OrderItems
    ON Orders.order_num = OrderItems.order_num
GROUP BY Customers.cust_id, Customers.cust_name
HAVING SUM(OrderItems.item_price * OrderItems.quantity) >= 1000
ORDER BY Customers.cust_name;


