CREATE DATABASE SalesManagement;
USE SalesManagement;

CREATE TABLE Product (
id INT AUTO_INCREMENT PRIMARY KEY,
product_name VARCHAR(100) NOT NULL,
product_manufac VARCHAR(100) NOT NULL,
price DECIMAL (12,2) NOT NULL,
stock INT DEFAULT 0
);


CREATE TABLE Customer (
customer_id INT AUTO_INCREMENT PRIMARY KEY,
customer_name VARCHAR(100) NOT NULL,
email VARCHAR(100) UNIQUE,
phone_number VARCHAR(100) NOT NULL,
address TEXT
);

CREATE TABLE Orders (
order_id INT AUTO_INCREMENT PRIMARY KEY,
order_date DATE,
total_money DECIMAL(12,2),
customer_id INT,
CONSTRAINT FOREIGN KEY (customer_id) REFERENCES Customer(customer_id)
);


CREATE TABLE Order_Detail (
    order_id INT,
    product_id INT,
    quantity INT NOT NULL,
    PRIMARY KEY (order_id, product_id),

    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Product(id)
);

ALTER TABLE Orders 
ADD note TEXT;

ALTER TABLE Product
CHANGE product_manufac nha_san_xuat VARCHAR(100);

DROP TABLE Order_Detail;
DROP TABLE Orders;


INSERT INTO Product VALUES
(1,'Iphone 15 PROMAX', 'APPLE', 25000000, 100),
(2,'GALAXY S25 ULTRA', 'SAMSUNG', 15000000,200),
(3,'MACBOOK AIR M2', 'APPLE', 30000000, 20),
(4,'ASUS TUF15', 'ASUS', 20000000, 10),
(5,'GPU RTX 5090', 'NVIDIA', 75000000, 5);


INSERT INTO Customer (customer_name, email, phone_number, address) VALUES
('Nguyen Thi A', 'a@gmail.com', '0123456789', 'TP.Hồ Chí Minh'),
('TRAN VAN B','b@gmail.com', '0836573918', 'Hà Nội'),
('HOANG VAN C','c@gmail.com', NULL, 'Hải Phòng'),
('PHAM THI D', 'd@gmail.com', '0900900160', 'Ninh Bình'),
('TRAN VAN E', 'e@gmail.com', NULL, 'Cần Thơ');


INSERT INTO Orders (order_date, total_money, customer_id) VALUES
('2026-03-28', 50000000, 1),
('2026-03-29', 40000000, 4),
('2026-03-30', 60000000, 3),
('2026-03-31', 30000000, 2),
('2026-04-01', 75000000, 5);

INSERT INTO Order_Detail VALUES
(1,1,2,25000000),
(2,5,1,75000000),
(5,4,1,20000000),
(3,5,2,75000000),
(4,3,2,30000000);


SET SQL_SAFE_UPDATES = 0;
UPDATE Product
SET price = price * 1.1
WHERE nha_san_xuat = 'APPLE';
SET SQL_SAFE_UPDATES = 1;


DELETE FROM customers
WHERE phone_number IS NULL;


SELECT *
FROM Product
WHERE price BETWEEN 10000000 AND 20000000;

SELECT p.product_name
FROM Product p
JOIN Order_Detail od ON p.id = od.product_id
WHERE od.order_id = 1;


SELECT o.*
FROM Orders o
JOIN Customer c ON o.customer_id = c.customer_id
WHERE c.address = 'TP.Hồ Chí Minh'