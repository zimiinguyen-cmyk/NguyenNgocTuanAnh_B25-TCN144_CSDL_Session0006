SELECT city, SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'COMPLETED'
GROUP BY city
HAVING SUM(total_price) > 0;

-- Vì dùng SUM() trong WHERE (chưa được tính ở bước đó). Sửa bằng cách chuyển điều kiện sang HAVING sau GROUP BY.