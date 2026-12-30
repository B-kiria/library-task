USE personal;

/* NAME BANG KIRIA ETANKI
DATE 30/12/26 */

ALTER TABLE Vendors
ADD vend_web CHAR(100);

UPDATE Vendors
SET vend_web = 'http:how to act'
WHERE vend_id = 'BRE02';

UPDATE Vendors
SET vend_web = 'http:what to do'
WHERE vend_id = 'BRS01';

UPDATE Vendors
SET vend_web = 'http:Dolls and toys'
WHERE vend_id = 'DLL01';

UPDATE Vendors
SET vend_web = 'http:games and fun'
WHERE vend_id = 'FNG01';

UPDATE Vendors
SET vend_web = 'http:Furball all around you'
WHERE vend_id = 'FRB01';

UPDATE Vendors
SET vend_web = 'http:jouets et ours dans votre maison'
WHERE vend_id = 'JTS01';



