USE personal;

/* NAME BANG KIRIA 
DATE 2026-12-22 */

SELECT  COUNT(quantity)
FROM OrderItems;

SELECT  COUNT(prod_name) AS prod_item
FROM Products
WHERE prod_id = 'BR01';

SELECT MAX(prod_price) AS max_price
FROM Products
WHERE prod_price <= 10;	

