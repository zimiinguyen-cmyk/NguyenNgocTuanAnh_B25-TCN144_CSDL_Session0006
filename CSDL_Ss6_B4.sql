CREATE DATABASE IF NOT EXISTS ss6_b4;
USE ss6_b4;

CREATE TABLE Hotels(
    hotel_id INT PRIMARY KEY AUTO_INCREMENT,
    hotel_name VARCHAR(100)
);

CREATE TABLE Orders(
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    status VARCHAR(20) NOT NULL,
    total_price DECIMAL(10,2) NOT NULL,
    hotel_id INT,
    FOREIGN KEY (hotel_id) REFERENCES Hotels(hotel_id)
);

INSERT INTO Hotels(hotel_name)
VALUES('Hotel A'),
      ('Hotel B'),
      ('Hotel C');

INSERT INTO Orders (hotel_id, status, total_price)
VALUES(1, 'COMPLETED', 3500000),
      (1, 'COMPLETED', 3300000),
      (2, 'COMPLETED', 5000000),
      (2, 'COMPLETED', 1000000),
      (3, 'CANCELLED', 9000000),
      (3, 'COMPLETED', 2500000);

SELECT 
    h.hotel_id,
    h.hotel_name
FROM Hotels h
JOIN Orders o ON h.hotel_id = o.hotel_id
WHERE o.status = 'COMPLETED'
GROUP BY h.hotel_id, h.hotel_name
HAVING 
    COUNT(o.order_id) >= 50
    AND AVG(o.total_price) > 3000000;