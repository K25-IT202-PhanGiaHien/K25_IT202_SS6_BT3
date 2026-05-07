-- Vinh danh khách sạn (lọc sớm)
SELECT hotel_id, COUNT(*) AS cnt, AVG(total_price) AS avg_price
FROM bookings
WHERE status = 'COMPLETED'
GROUP BY hotel_id
HAVING COUNT(*) >= 50 AND AVG(total_price) > 3000000;

-- Chống gian lận (đếm tổng + đếm hủy bằng CASE)
SELECT user_id
FROM bookings
GROUP BY user_id
HAVING COUNT(*) >= 10
   AND SUM(CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END) > 5;

-- Tối ưu ngắn: tạo index partial/compound trên status,hotel_id để giảm I/O