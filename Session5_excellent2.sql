-- [Bài tập] Phân tích nhân sự và lương trong công ty

create table excellent2.departments
(
    dept_id   serial primary key,
    dept_name varchar(100)
);

create table excellent2.employees
(
    emp_id    serial primary key,
    emp_name  varchar,
    dept_id   int,
    foreign key (dept_id) references excellent2.departments (dept_id),
    salary    numeric(10, 2),
    hire_date date
);

create table excellent2.project
(
    project_id   serial primary key,
    project_name varchar(100),
    dept_id      int,
    foreign key (dept_id) references excellent2.departments (dept_id)
);

INSERT INTO excellent2.departments (dept_id, dept_name)
VALUES (1, 'IT'),
       (2, 'HR'),
       (3, 'Finance');

insert into excellent2.employees (emp_name, dept_id, salary, hire_date)
values ('Nguyễn Văn Huy', 1, 18000000, '2021-05-15'), -- IT
       ('Lê Quốc Trung', 1, 15000000, '2023-02-10'),  -- IT
       ('Đặng Hữu Tài', 1, 25000000, '2022-11-20'),   -- IT (Max IT)
       ('Trần Thị Mai', 2, 12000000, '2020-08-01'),   -- HR
       ('Bùi Thị Lan', 2, 20000000, '2018-03-25'),    -- HR (Max HR)
       ('Phạm Ngọc Hân', 3, 14000000, '2019-12-12'); -- Finance;

INSERT INTO excellent2.project (project_name, dept_id)
VALUES ('App Mobile X', 1),
       ('Web Admin Y', 1),
       ('Recruitment 2026', 2),
       ('Annual Audit', 3);

-- 1. ALIAS:
-- Hiển thị danh sách nhân viên gồm: Tên nhân viên, Phòng ban, Lương
-- dùng bí danh bảng ngắn (employees as e,departments as d).

select e.emp_name, d.dept_name, e.salary
from excellent2.employees e
         join excellent2.departments d on e.dept_id = d.dept_id;

-- 2. Aggregate Functions:
-- Tính:
-- Tổng quỹ lương toàn công ty
-- Mức lương trung bình
-- Lương cao nhất, thấp nhất
-- Số nhân viên

select sum(salary) as "Tổng quỹ lương",
       avg(salary) as "Lương trung bình",
       max(salary) as "Lương cao nhất",
       min(salary) as "Lương thấp nhất",
       count(*)    as "Số nhân viên"
from excellent2.employees;

-- 3. GROUP BY / HAVING:
-- Tính mức lương trung bình của từng phòng ban
-- chỉ hiển thị những phòng ban có lương trung bình > 15.000.000

select dept_id as "Phòng ban", avg(salary) as "Lương trung bình"
from excellent2.employees
group by dept_id
having avg(salary) > 15000000;

select p.project_name, d.dept_name, e.emp_id, e.emp_name
from excellent2.project p
         join excellent2.departments d on p.dept_id = d.dept_id
         join excellent2.employees e on d.dept_id = e.dept_id

-- 5. Subquery:
-- Tìm nhân viên có lương cao nhất trong mỗi phòng ban
-- Gợi ý: Subquery lồng trong WHERE salary = (SELECT MAX(...))
/*
 - Lương cao nhất của từng phòng ban
 - Lấy tt nhân viên của từng phòng ban có mức lương cao nhất
 */
select e.*
from excellent2.employees e
where (e.dept_id, e.salary) in
(select e.dept_id, max(salary)
from excellent2.employees e
group by e.dept_id);




