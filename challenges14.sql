USE personal;

/* NAME BANG KIRIA
DATE 29/12/26 */

INSERT INTO Customers( cust_id,
					   cust_name,
                       cust_contact,
                       cust_email,
                       cust_address,
                       cust_city,
                       cust_state,
                       cust_country)
VALUES (330084,
        'Bang Kiria',
        6778384,
        'bangkiria@gmail.com',
        'st luke street',
        'Buea Town',
        'BT',
        'Cameroon');
        

CREATE TABLE OrderCopy AS SELECT * FROM Orders;

CREATE TABLE OrderItemsCopy AS SELECT * FROM OrderItems;