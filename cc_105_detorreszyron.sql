CREATE TABLE customers(
customer_id INT PRIMARY KEY,
first_name VARCHAR(50),
last_name VARCHAR(50),
barangay VARCHAR(50)
);

CREATE TABLE shops(
shop_id INT PRIMARY KEY,
shop_name VARCHAR(50),
barangay VARCHAR(50),
shop_type VARCHAR(30)
);

CREATE TABLE purchases(
purchase_id INT PRIMARY KEY,
customer_id INT,
shop_id INT,
purchase_date DATE,
amount DECIMAL(10,2),
FOREIGN KEY(customer_id) REFERENCES customers(customer_id),
FOREIGN KEY(shop_id) REFERENCES shops(shop_id)
);

INSERT INTO customers VALUES
(1,'Maria','Santos','Balintawak'),
(2,'Juan','Reyes','San Carlos'),
(3,'Ana','Cruz','Tambo'),
(4,'Pedro','Gomez','Bugtong na Pulo'),
(5,'Liza','Ramos','Dita');

INSERT INTO shops VALUES
(101,'Mama Sari-Sari','Balintawak','Grocery'),
(102,'Lipa Bake Shop','San Carlos','Bakery'),
(103,'Tamo Hardware','Tambo','Hardware'),
(104,'Fresh Harvest','Bugtong na Pulo','Market'),
(105,'Dita Fashion','Dita','Clothing');

INSERT INTO purchases VALUES
(201,1,101,'2025-12-05',450.25),
(202,2,102,'2025-12-06',280.50),
(203,3,103,'2025-12-06',1250.75),
(204,4,104,'2025-12-07',890.00),
(205,5,105,'2025-12-07',1599.99);

SELECT first_name, last_name, barangay FROM customers WHERE barangay = 'Balintawak';

SELECT purchase_id, purchase_date, amount FROM purchases ORDER BY amount DESC;

SELECT shop_id, COUNT(purchase_id) AS total_sales FROM purchases GROUP BY shop_id;

UPDATE purchases SET amount = 950.00 WHERE purchase_id = 204;

DELETE FROM purchases WHERE purchase_id = 202;

SELECT c.first_name, c.last_name, s.shop_name, p.purchase_date, p.amount
FROM customers c
JOIN purchases p ON c.customer_id = p.customer_id
JOIN shops s ON p.shop_id = s.shop_id;


