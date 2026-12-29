USE personal;

/*NAME BANG KIRIA ETANKI
DATE 28/12/26 */


SELECT cust_id
FROM Orders
WHERE order_num IN (SELECT order_num
                 FROM OrderItems
                  WHERE item_price >= 10) ;



SELECT order_date, cust_id
FROM Orders
WHERE order_num IN (SELECT order_num
                   FROM OrderItems
                   WHERE prod_id = 'BR01')
ORDER BY order_date;

SELECT cust_email
FROM Customers
WHERE cust_id IN(SELECT cust_id
                  FROM Orders
				  WHERE order_num IN (SELECT order_num
                                      FROM OrderItems
							          WHERE prod_id = 'BR01'));


SELECT cust_id, 
       (SELECT SUM(item_price*quantity)
       FROM OrderItems
       WHERE OrderItems.order_num = Orders.order_num) AS total_ordered
FROM Orders
ORDER BY total_ordered DESC;


SELECT prod_name, 
       (SELECT SUM(quantity)
       FROM OrderItems
       WHERE OrderItems.prod_id = Products.prod_id) AS quant_sold
FROM Products;
