-- [Bài tập] Phân tích học tập và điểm số sinh viên

CREATE TABLE execellent1.courses
(
    id          SERIAL PRIMARY KEY,
    course_name VARCHAR(100),
    major       VARCHAR(50),
    credits     INT
);

INSERT INTO execellent1.courses (course_name, major, credits)
VALUES ('Lập trình C#', 'IT', 3),
       ('Cấu trúc dữ liệu', 'IT', 4),
       ('Kế toán doanh nghiệp', 'Finance', 3),
       ('Marketing căn bản', 'Marketing', 2),
       ('Kinh tế vĩ mô', 'Finance', 3);

CREATE TABLE execellent1.students
(
    id        SERIAL PRIMARY KEY,
    full_name VARCHAR(100),
    major     VARCHAR(50)
);

INSERT INTO execellent1.students (full_name, major)
VALUES ('Nguyễn Văn Vũ', 'IT'),
       ('Lê Thị Mai', 'IT'),
       ('Trần Quốc Tuấn', 'Finance'),
       ('Phạm Minh Hạnh', 'Marketing'),
       ('Hoàng Anh Đức', 'Finance');

CREATE TABLE execellent1.enrollments
(
    id         SERIAL PRIMARY KEY,
    student_id INT,
    course_id  INT,
    score      DECIMAL(4, 2),
    FOREIGN KEY (student_id) REFERENCES execellent1.students (id),
    FOREIGN KEY (course_id) REFERENCES execellent1.courses (id)
);

INSERT INTO execellent1.enrollments (student_id, course_id, score)
VALUES (1, 1, 8.5),
       (1, 2, 9.0),
       (2, 1, 7.0),
       (2, 2, 6.5),
       (3, 3, 7.5),
       (3, 5, 8.0),
       (4, 4, 6.0),
       (5, 3, 5.0),
       (5, 5, 5.5);

-- 1. ALIAS:
-- Liệt kê danh sách sinh viên cùng tên môn học và điểm
-- dùng bí danh bảng ngắn (vd. s, c, e)
-- và bí danh cột như Tên sinh viên, Môn học, Điểm

select
    s.full_name AS "Tên sinh viên",
    c.course_name AS "Môn học",
    e.score AS "Điểm số"
from execellent1.students s
join execellent1.enrollments e on s.id = e.student_id
join execellent1.courses c on e.course_id = c.id;

-- 2.Aggregate Functions:
-- Tính cho từng sinh viên:
-- Điểm trung bình
-- Điểm cao nhất
-- Điểm thấp nhất

select
    s.full_name AS "Tên sinh viên",
    AVG(e.score) AS "Điểm trung bình",
    MAX(e.score) AS "Cao nhất",
    MIN(e.score) AS "Thấp nhất"
from execellent1.students s
join execellent1.enrollments e on s.id = e.student_id
group by s.id;

-- 3. GROUP BY / HAVING:
-- Tìm ngành học (major) có điểm trung bình cao hơn 7.5

select
    c.major as "Ngành học",
    round(avg(e.score), 2) as "Điểm trung bình ngành"
from execellent1.courses c
join execellent1.enrollments e on c.id = e.course_id
group by c.major
having avg(e.score) > 7.5

-- 4. JOIN:
-- Liệt kê tất cả sinh viên, môn học, số tín chỉ và điểm (JOIN 3 bảng)

select
    s.full_name as "Tên Sinh Viên",
    c.course_name as "Môn Học",
    c.credits as "Tín chỉ",
    e.score as "Điểm"
from execellent1.students s
join execellent1.enrollments e on s.id = e.student_id
join execellent1.courses c on c.id = e.course_id

-- 5. Subquery:
-- Tìm sinh viên có điểm trung bình cao hơn điểm trung bình toàn trường
-- Gợi ý: dùng AVG(score) trong subquery
/*
 - Điểm tb toàn trường
 - Lấy tt sinh viên có điểm trung bình cao hơn điểm trung bình toàng trương
 */
select e.id, avg(e.score)
from execellent1.enrollments e
group by e.id
having avg(e.score) > (select avg(e.score)
                       from execellent1.enrollments e)






