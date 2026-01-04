CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    total_amount DECIMAL(10,2) NOT NULL,
    order_date DATE NOT NULL,
    status ENUM('pending', 'completed', 'cancelled') NOT NULL
);

INSERT INTO orders (customer_id, total_amount, order_date, status) VALUES
(1, 3200000, '2024-12-01', 'completed'),
(2, 7800000, '2024-12-02', 'completed'),
(3, 1500000, '2024-12-03', 'pending'),
(4, 9500000, '2024-12-04', 'completed'),
(5, 4200000, '2024-12-05', 'cancelled'),
(1, 6200000, '2024-12-06', 'completed'),
(2, 2800000, '2024-12-07', 'pending'),
(3, 5100000, '2024-12-08', 'completed'),
(4, 7300000, '2024-12-09', 'completed'),
(5, 1900000, '2024-12-10', 'pending'),
(1, 8600000, '2024-12-11', 'completed'),
(2, 2400000, '2024-12-12', 'pending'),
(3, 6700000, '2024-12-13', 'completed'),
(4, 3100000, '2024-12-14', 'completed'),
(5, 5400000, '2024-12-15', 'pending');

SELECT *
FROM orders
WHERE status != 'cancelled'
ORDER BY order_date DESC
LIMIT 5 OFFSET 0;

SELECT *
FROM orders
WHERE status != 'cancelled'
ORDER BY order_date DESC
LIMIT 5 OFFSET 5;

SELECT *
FROM orders
WHERE status != 'cancelled'
ORDER BY order_date DESC
LIMIT 5 OFFSET 10;
