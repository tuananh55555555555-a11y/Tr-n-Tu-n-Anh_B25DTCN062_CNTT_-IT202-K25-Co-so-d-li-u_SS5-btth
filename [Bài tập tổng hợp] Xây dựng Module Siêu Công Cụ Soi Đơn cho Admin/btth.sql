DROP TABLE IF EXISTS Orders;

CREATE TABLE Orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    total_amount INT NOT NULL,
    status VARCHAR(20) NOT NULL,
    note VARCHAR(255)
);

INSERT INTO Orders (user_id, total_amount, status, note) VALUES 
(101, 2500000, 'PAID', 'giao gấp cho khách VIP'),
(NULL, 3000000, 'PAID', 'đơn hệ thống'),
(102, 4500000, 'SHIPPED', 'xử lý gấp'),
(NULL, 4800000, 'PAID', 'auto generate'),
(103, 2100000, 'PROCESSING', 'gấp nhẹ'),
(NULL, 3900000, 'PAID', 'đơn test hệ thống'),
(104, 3000000, 'CANCELLED', 'gấp nhưng đã hủy'),
(NULL, 4000000, 'CANCELLED', 'auto nhưng hủy'),
(105, 1000000, 'PAID', 'gấp nhưng quá nhỏ'),
(NULL, 6000000, 'PAID', 'auto nhưng quá lớn'),
(106, 3000000, 'PAID', 'bình thường'),
(107, 3500000, 'SHIPPED', 'không có gì đặc biệt'),
(NULL, 7000000, 'PAID', 'auto lớn bất thường'),
(108, 3000000, 'CANCELLED', 'gấp cực'),
(109, 2200000, 'PAID', 'gấp xử lý ngay'),
(NULL, 4100000, 'PROCESSING', 'auto urgent'),
(110, 5000000, 'PAID', 'gấp cuối ngày'),
(NULL, 2000000, 'SHIPPED', 'đơn hệ thống'),
(111, 4300000, 'PAID', 'gấp nhanh'),
(NULL, 2600000, 'PROCESSING', 'auto order');

SELECT 
    order_id, 
    user_id, 
    total_amount, 
    status, 
    note,
    CASE 
        WHEN total_amount > 4000000 THEN 'Nguy hiểm' 
        ELSE 'Bình thường' 
    END AS Alert_Level
FROM Orders
WHERE total_amount BETWEEN 2000000 AND 5000000 
  AND status <> 'CANCELLED' 
  AND (note LIKE '%gấp%' OR user_id IS NULL)
ORDER BY total_amount DESC
LIMIT 20; 
