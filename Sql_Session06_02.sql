--create database CSDL_session06_02
create database CSDL_session06_02;
--create table Employee
create table Employee(
    id serial primary key,
	full_name varchar(100),
	department varchar(50),
	salary numeric(10, 2),
	hire_date date
);

--Thêm 6 nhân viên mới
insert into Employee (full_name, department, salary, hire_date) values
('Nguyen Van An', 'IT', 8000000, '2023-03-15'),
('Tran Thi Binh', 'HR', 5500000, '2022-11-01'),
('Le Hoang Anh', 'IT', 10000000, '2023-07-20'),
('Pham Minh Quan', 'Finance', 7000000, '2021-05-10'),
('Do Thi Lan', 'Marketing', 6000000, '2023-01-05'),
('Vu Tuan An', 'IT', 5800000, '2023-10-02');

--Cập nhật mức lương tăng 10% cho nhân viên thuộc phòng IT
update Employee set salary = salary * 1.1 where department = 'IT';

--Xóa nhân viên có mức lương dưới 6,000,000
delete from Employee where salary < 6000000;

--Liệt kê các nhân viên có tên chứa chữ “An” (không phân biệt hoa thường)
select * from Employee where full_name ilike '%An%';

--Hiển thị các nhân viên có ngày vào làm việc trong khoảng từ '2023-01-01' đến '2023-12-31'
select * from Employee where hire_date between '2023-01-01' and '2023-12-31';