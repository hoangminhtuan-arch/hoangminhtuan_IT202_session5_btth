create database btth_ss5;

use btth_ss5;

CREATE TABLE orders(
	order_id INT,
	total_amount INT,
	note TEXT,
    user_id INT,
    status varchar(10)
);

INSERT INTO orders (order_id, total_amount, note, user_id, status) VALUES
(1, 220000, 'Giao buổi sáng', 201, 'DELIVERED'),
(2, 780000, 'Nhớ kiểm tra hàng', 202, 'PENDING'),
(3, 99000, NULL, 203, 'CANCELLED'),
(4, 1350000, 'Đóng gói kỹ', 204, 'SHIPPED'),
(5, 470000, 'Giao trước 12h', 205, 'DELIVERED'),
(6, 2500000, 'Giao gấp giúp', 206, 'PENDING'),
(7, 3100000, NULL, NULL, 'SHIPPED'),
(8, 65000, 'Ít đường', 207, 'DELIVERED'),
(9, 540000, NULL, 208, 'PENDING'),
(10, 120000, 'Giao tối', 209, 'CANCELLED'),
(11, 4100000, 'Đơn gấp', 210, 'PENDING'),
(12, 4800000, NULL, NULL, 'SHIPPED'),
(13, 175000, 'Thêm đá riêng', 211, 'DELIVERED'),
(14, 2900000, 'Khách quen', 212, 'SHIPPED'),
(15, 5100000, 'Đơn lớn', 213, 'PENDING');


SELECT order_id, total_amount, note, user_id, status,
    CASE 
        WHEN total_amount > 4000000 THEN 'Nguy hiểm'
        ELSE 'Bình thường'
    END AS Alert_Level
FROM Orders 
WHERE 
    total_amount BETWEEN 2000000 AND 5000000
    AND status <> 'CANCELLED'
    AND (
        note LIKE '%gấp%' 
        OR user_id IS NULL
    )
ORDER BY total_amount DESC
LIMIT 20 OFFSET 0;


select * from orders;