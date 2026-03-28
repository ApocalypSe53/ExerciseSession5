-- [Bài tập] Tìm sản phẩm bán chạy nhất và so sánh doanh thu giữa các nhóm

CREATE TABLE good12.products
(
    product_id   INT PRIMARY KEY,
    product_name VARCHAR(100),
    category     VARCHAR(50)
);

INSERT INTO good12.products (product_id, product_name, category)
VALUES (1, 'Laptop Dell', 'Electronics'),
       (2, 'IPhone 15', 'Electronics'),
       (3, 'Bàn học gỗ', 'Furniture'),
       (4, 'Ghế xoay', 'Furniture');

CREATE TABLE good12.orders
(
    order_id    INT PRIMARY KEY,
    product_id  INT,
    quantity    INT,
    total_price DECIMAL(15, 2),
    FOREIGN KEY (product_id) REFERENCES good12.products (product_id)
);

INSERT INTO good12.orders (order_id, product_id, quantity, total_price)
VALUES (101, 1, 2, 2200),
       (102, 2, 3, 3300),
       (103, 3, 5, 2500),
       (104, 4, 4, 1600),
       (105, 1, 1, 1100);

-- Viết truy vấn hiển thị tổng doanh thu (SUM(total_price)) và số lượng sản phẩm bán được (SUM(quantity)) cho từng nhóm danh mục (category)
-- Đặt bí danh cột như sau:
-- total_sales cho tổng doanh thu
-- total_quantity cho tổng số lượng
-- Viết truy vấn hiển thị tổng doanh thu (SUM(total_price)) và số lượng sản phẩm bán được (SUM(quantity)) cho từng nhóm danh mục (category)
-- Đặt bí danh cột như sau:
-- total_sales cho tổng doanh thu
-- total_quantity cho tổng số lượng
-- Chỉ hiển thị những nhóm có tổng doanh thu lớn hơn 2000
-- Sắp xếp kết quả theo tổng doanh thu giảm dần
SELECT p.category,
       SUM(o.total_price) AS total_sales,
       SUM(o.quantity)    AS total_quantity
FROM good12.products p
         JOIN good12.orders o ON p.product_id = o.product_id
GROUP BY p.category
HAVING SUM(o.total_price) > 2000
ORDER BY total_sales DESC;

-- Viết truy vấn con (Subquery) để tìm sản phẩm có doanh thu cao nhất trong bảng orders
-- Hiển thị: product_name, total_revenue
-- Viết truy vấn hiển thị tổng doanh thu theo từng nhóm category (dùng JOIN + GROUP BY)

SELECT
    p.product_name,
    SUM(o.total_price) AS total_revenue
FROM good12.products p
         JOIN good12.orders o ON p.product_id = o.product_id
GROUP BY p.product_name
HAVING SUM(o.total_price) = (
    -- Subquery lấy ra con số doanh thu cao nhất (3300)
    SELECT MAX(revenue)
    FROM (
             SELECT SUM(total_price) AS revenue
             FROM good12.orders
             GROUP BY product_id
         ) AS temp_table
);

