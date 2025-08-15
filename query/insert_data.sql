use yf_crouse;

INSERT INTO tb_bas_department
(dept_code, dept_name, dept_level, is_active, create_time, create_user)
VALUES
('B170', '資訊部', 'BU', 1, NOW(), 'admin');

INSERT INTO tb_bas_employee 
(emp_code, emp_name, emp_email, emp_phone, dept_id, job_title, hire_date, is_active, create_time, create_user)
VALUES
('2500596', '瓜瓜', 'ming@example.com', '0912345678', 1, '工程師', '2024-08-01', 1, NOW(), 'admin');
