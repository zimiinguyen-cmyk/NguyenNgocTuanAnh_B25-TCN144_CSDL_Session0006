CREATE DATABASE ss6_b3;

USE ss6_b3;

CREATE TABLE Orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    status VARCHAR(20) NOT NULL
);

INSERT INTO Orders (user_id, status)
VALUES(1, 'COMPLETED'),
      (1, 'CANCELLED'),
      (1, 'PENDING'),
      (2, 'COMPLETED'),
      (2, 'CANCELLED'),
      (2, 'PENDING'),
      (3, 'CANCELLED'),
      (3, 'COMPLETED');
      
SELECT 
    user_id,
    COUNT(*) AS total_orders,
    SUM(CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END) AS cancelled_orders
FROM Orders
GROUP BY user_id
HAVING 
    COUNT(*) >= 10
    AND SUM(CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END) > 5;