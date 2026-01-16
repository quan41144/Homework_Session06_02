-- Create database Homework_session06_02
create database Homework_session06_02;
-- Create table Employee
create table employee(
	id serial primary key,
	full_name varchar(100),
	department varchar(50),
	salary numeric(10,2),
	hire_date date
);
select * from employee;
-- Thêm 6 nhân viên mới
insert into employee(full_name, department, salary, hire_date) values
('Đặng Thành An', 'Marketing', 7000000, '2023-10-10'),
('Nguyễn Đức Hồng Quân', 'IT', 10000000, '2023-01-01'),
('Vũ Hải An', 'IT', 9000000, '2024-01-01'),
('Nguyễn Xuân Bích', 'Marketing', 6000000, '2024-10-10'),
('Bùi Thanh Sang', 'IT', 11000000, '2022-10-10'),
('Nguyễn Thành An', 'Marketing', 8000000, '2023-12-05');

-- Cập nhật mức lương tăng 10% cho nhân viên thuộc phòng IT
update employee
set salary = salary * 1.1
where department = 'IT';

-- Xóa nhân viên có mức lương dưới 6,000,000
delete from employee
where salary < 6000000;

-- Liệt kê các nhân viên có tên chứa chữ “An” (không phân biệt hoa thường)
select * from employee
where full_name ilike '%An%';

-- Hiển thị các nhân viên có ngày vào làm việc trong khoảng từ '2023-01-01' đến '2023-12-31'
select * from employee
where hire_date between '2023-01-01' and '2023-12-31';