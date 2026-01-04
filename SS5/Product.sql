CREATE DATABASE shop_db;

USE shop_db;

CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(255) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL,
    sold_quantity INT NOT NULL,
    status ENUM('active', 'inactive') NOT NULL
);

INSERT INTO products (product_name, price, stock, sold_quantity, status) VALUES
('Laptop Dell', 15000000, 20, 120, 'active'),
('Laptop HP', 14000000, 15, 95, 'active'),
('Chuột Logitech', 350000, 100, 300, 'active'),
('Bàn phím cơ', 1200000, 50, 180, 'active'),
('Tai nghe Bluetooth', 900000, 60, 210, 'active'),
('Màn hình Samsung', 4200000, 30, 160, 'active'),
('USB 32GB', 180000, 200, 400, 'active'),
('Ổ cứng SSD 512GB', 2300000, 40, 140, 'active'),
('Webcam', 850000, 70, 130, 'active'),
('Loa Bluetooth', 1100000, 55, 170, 'active'),
('Chuột không dây', 450000, 90, 155, 'active'),
('Balo laptop', 650000, 80, 145, 'active'),
('Hub USB', 500000, 75, 125, 'active'),
('Đế tản nhiệt', 700000, 60, 115, 'active'),
('Tai nghe có dây', 250000, 120, 220, 'active');

SELECT *
FROM products
WHERE status = 'active'
ORDER BY sold_quantity DESC
LIMIT 10;

SELECT *
FROM products
WHERE status = 'active'
ORDER BY sold_quantity DESC
LIMIT 5 OFFSET 10;

SELECT *
FROM products
WHERE status = 'active'
  AND price < 2000000
ORDER BY sold_quantity DESC;
