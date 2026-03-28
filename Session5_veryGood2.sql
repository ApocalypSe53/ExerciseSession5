-- 1. Bảng Khách hàng
CREATE TABLE verygood2.customers
(
    id            SERIAL PRIMARY KEY,
    customer_name VARCHAR(100),
    city          VARCHAR(50)
);

-- 2. Bảng Đơn hàng
CREATE TABLE verygood2.orders
(
    id           SERIAL PRIMARY KEY,
    customer_id  INT,
    order_date   DATE,
    total_amount DECIMAL(15, 2),
    FOREIGN KEY (customer_id) REFERENCES verygood2.customers (id)
);

-- 3. Bảng Chi tiết đơn hàng
CREATE TABLE verygood2.order_items
(
    id           SERIAL PRIMARY KEY,
    order_id     INT,
    product_name VARCHAR(100),
    quantity     INT,
    price        DECIMAL(15, 2),
    FOREIGN KEY (order_id) REFERENCES verygood2.orders (id)
);

-- Chèn dữ liệu mẫu
INSERT INTO verygood2.customers (customer_name, city)
VALUES ('Vũ Dev', 'Hà Nội'),
       ('Mai HR', 'Hà Nội'),
       ('Tuấn Sales', 'Đà Nẵng'),
       ('Lan Admin', 'TPHCM');

INSERT INTO verygood2.orders (customer_id, order_date, total_amount)
VALUES (1, '2026-01-10', 5000),
       (1, '2026-02-15', 7000),  -- Vũ (Tổng: 12.000)
       (2, '2026-01-20', 3000),  -- Mai
       (3, '2026-03-01', 15000), -- Tuấn
       (4, '2026-03-05', 2000); -- Lan

INSERT INTO verygood2.order_items (order_id, product_name, quantity, price)
VALUES (1, 'Laptop Gaming', 1, 5000),
       (2, 'Bàn phím cơ', 2, 3500),
       (3, 'Ghế Công thái học', 1, 3000),
       (4, 'Màn hình 4K', 1, 15000),
       (5, 'Chuột không dây', 2, 1000);

-- 1.ALIAS:
-- Hiển thị danh sách tất cả các đơn hàng với các cột:
-- Tên khách (customer_name)
-- Ngày đặt hàng (order_date)
-- Tổng tiền (total_amount)

select
    c.customer_name as "Tên Khách Hàng",
    o.order_date as "Ngày Đắt Hàng",
    o.total_amount as "Tổng Tiền"
    from verygood2.customers c
join verygood2.orders o on c.id = o.customer_id

-- 2. Aggregate Functions:
-- Tính các thông tin tổng hợp:
-- Tổng doanh thu (SUM(total_amount))
-- Trung bình giá trị đơn hàng (AVG(total_amount))
-- Đơn hàng lớn nhất (MAX(total_amount))
-- Đơn hàng nhỏ nhất (MIN(total_amount))
-- Số lượng đơn hàng (COUNT(order_id))

select
    sum(o.total_amount) as "Tổng Doanh Thu",
    avg(o.total_amount) as "Trung Bình Giá Trị Đơn Hàng",
    max(o.total_amount) as "Đơn Hàng Lớn Nhất",
    min(o.total_amount) as "Đơn Hàng Nhỏ Nhất",
    count(o.id) as "Số Lượng Đơn Hàng"
    from verygood2.orders o;

-- 3. GROUP BY / HAVING:
-- Tính tổng doanh thu theo từng thành phố
-- chỉ hiển thị những thành phố có tổng doanh thu lớn hơn 10.000

select
    c.city as "Tên Thành Phố",
    sum(o.total_amount) as "Tổng số lương của toàn thành phố"

from verygood2.customers c
join verygood2.orders o on c.id = o.customer_id
group by c.city
having sum(o.total_amount) > 10000;

-- 4. JOIN:
-- Liệt kê tất cả các sản phẩm đã bán, kèm:
-- Tên khách hàng
-- Ngày đặt hàng
-- Số lượng và giá
-- (JOIN 3 bảng customers, orders, order_items)

select

from verygood2.customers c
join verygood2.orders o on c.id = o.customer_id
join verygood2.order_items oi on o.id = oi.order_id

-- 5. Subquery:
-- Tìm tên khách hàng có tổng doanh thu cao nhất.
-- Gợi ý: Dùng SUM(total_amount) trong subquery để tìm MAX

SELECT c.customer_name, SUM(o.total_amount) AS total_spent
FROM verygood2.customers c
         JOIN verygood2.orders o ON c.id = o.customer_id
GROUP BY c.customer_name
HAVING SUM(o.total_amount) = (select max(revenue_per_customer)
                              from (select sum(total_amount) as revenue_per_customer
                                    from verygood2.orders
                                    group by customer_id));


