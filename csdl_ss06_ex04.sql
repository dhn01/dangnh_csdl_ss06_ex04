-- Create table OrderInfo
CREATE TABLE OrderInfo
(
    id          SERIAL PRIMARY KEY,
    customer_id INT,
    order_date  DATE,
    total       NUMERIC(10, 2),
    status      VARCHAR(20)
);

-- Thêm 5 đơn hàng mẫu với tổng tiền khác nhau
INSERT INTO OrderInfo (customer_id, order_date, total, status)
VALUES (1, '2024-10-03', 750000, 'Completed'),
       (2, '2024-10-15', 450000, 'Pending'),
       (3, '2024-10-28', 1200000, 'Completed'),
       (1, '2024-11-05', 680000, 'Processing'),
       (4, '2024-09-20', 300000, 'Cancelled');

-- Truy vấn các đơn hàng có tổng tiền lớn hơn 500,000
select *
from OrderInfo
where total > 500000;

-- Truy vấn các đơn hàng có ngày đặt trong tháng 10 năm 2024
select *
from OrderInfo
where order_date between '2024-10-01' and '2024-10-31';

-- Liệt kê các đơn hàng có trạng thái khác “Completed”
select *
from OrderInfo
where status <> 'Completed';

-- Lấy 2 đơn hàng mới nhất
select *
from OrderInfo
order by order_date desc
limit 2;