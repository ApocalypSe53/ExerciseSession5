-- [Bài tập] Phân tích doanh thu theo khách hàng và phát hiện khách hàng tiềm năng

CREATE TABLE verygood1.customers
(
    customer_id   INT PRIMARY KEY,
    customer_name VARCHAR(100),
    city          VARCHAR(50)
);

CREATE TABLE verygood1.orders
(
    order_id    INT PRIMARY KEY,
    customer_id INT,
    order_date  DATE,
    total_price DECIMAL(15, 2),
    FOREIGN KEY (customer_id) REFERENCES verygood1.customers (customer_id)
);

CREATE TABLE verygood1.order_items
(
    item_id    INT PRIMARY KEY,
    order_id   INT,
    product_id INT,
    quantity   INT,
    price      DECIMAL(15, 2),
    FOREIGN KEY (order_id) REFERENCES verygood1.orders (order_id)
);

INSERT INTO verygood1.customers (customer_id, customer_name, city)
VALUES (1, 'Nguyễn Văn A', 'Hà Nội'),
       (2, 'Trần Thị B', 'Đà Nẵng'),
       (3, 'Lê Văn C', 'Hồ Chí Minh'),
       (4, 'Phạm Thị D', 'Hà Nội');

INSERT INTO verygood1.orders (order_id, customer_id, order_date, total_price)
VALUES (101, 1, '2024-12-20', 3000),
       (102, 2, '2025-01-05', 1500),
       (103, 1, '2025-02-10', 2500),
       (104, 3, '2025-02-15', 4000),
       (105, 4, '2025-03-01', 800);

INSERT INTO verygood1.order_items (item_id, order_id, product_id, quantity, price)
VALUES (1, 101, 1, 2, 1500),
       (2, 102, 2, 1, 1500),
       (3, 103, 3, 5, 500),
       (4, 104, 2, 4, 1000);

-- 1. Viết truy vấn hiển thị tổng doanh thu và tổng số đơn hàng của mỗi khách hàng:
-- Chỉ hiển thị khách hàng có tổng doanh thu > 2000
-- Dùng ALIAS: total_revenue và order_count

SELECT
    c.customer_name AS "Tên khách hàng",
    SUM(o.total_price) AS total_revenue,
    COUNT(o.order_id) AS order_count
FROM verygood1.customers c
         JOIN verygood1.orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING SUM(o.total_price) > 2000;

-- 2. Viết truy vấn con (Subquery) để tìm doanh thu trung bình của tất cả khách hàng
-- Sau đó hiển thị những khách hàng có doanh thu lớn hơn mức trung bình đó

SELECT
    c.customer_name,
    SUM(o.total_price) AS total_spent
FROM verygood1.customers c
         JOIN verygood1.orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_name
HAVING SUM(o.total_price) > (
    SELECT AVG(customer_revenue)
    FROM (
             SELECT SUM(total_price) AS customer_revenue
             FROM verygood1.orders
             GROUP BY customer_id
         ) AS avg_table
);

-- 3. Dùng HAVING + GROUP BY để lọc ra thành phố có tổng doanh thu cao nhất

SELECT
    c.city,
    SUM(o.total_price) AS city_revenue
FROM verygood1.customers c
         JOIN verygood1.orders o ON c.customer_id = o.customer_id
GROUP BY c.city
ORDER BY city_revenue DESC
LIMIT 1;

-- 4. (Mở rộng) Hãy dùng INNER JOIN giữa customers, orders, order_items để hiển thị chi tiết:
-- Tên khách hàng, tên thành phố, tổng sản phẩm đã mua, tổng chi tiêu
SELECT
    c.customer_name AS "Tên khách hàng",
    c.city AS "Thành phố",
    SUM(oi.quantity) AS "Tổng sản phẩm đã mua",
    SUM(o.total_price) AS "Tổng chi tiêu"
FROM verygood1.customers c
         JOIN verygood1.orders o ON c.customer_id = o.customer_id
         JOIN verygood1.order_items oi ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.customer_name, c.city;

