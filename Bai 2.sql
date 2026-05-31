create schema bai_2;

create table  Employee (
    id serial primary key ,
    full_name varchar(100),
    department varchar(50),
    salery numeric(10,2),
    hire_date date
);

INSERT INTO Employee (full_name, department, salery, hire_date)
VALUES
    ('Nguyen Van An', 'IT', 12000000, '2023-03-15'),
    ('Tran Thi Binh', 'HR', 8000000, '2022-08-20'),
    ('Le Hoang Nam', 'IT', 15000000, '2023-06-10'),
    ('Pham Minh Anh', 'Marketing', 7000000, '2023-11-05'),
    ('Do Thi Lan', 'Finance', 5500000, '2024-01-12'),
    ('Nguyen Tuan Anh', 'IT', 9500000, '2023-09-18');

-- Cập nhật mức lương tăng 10% cho nhân viên thuộc phòng IT --
UPDATE Employee
SET salery = salery * 1.10
WHERE department = 'IT';

--  Xóa nhân viên có mức lương dưới 6.000.000 --
DELETE FROM Employee
WHERE salery < 6000000;

-- Liệt kê các nhân viên có tên chứa chữ "An" (không phân biệt hoa thường) --
SELECT *
FROM Employee
WHERE full_name ILIKE '%an%';

-- Hiển thị các nhân viên có ngày vào làm việc từ 2023-01-01 đến 2023-12-31 --
SELECT *
FROM Employee
WHERE hire_date >= '2023-01-01'
AND hire_date <= '2023-12-31';