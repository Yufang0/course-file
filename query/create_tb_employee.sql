use yf_crouse;

CREATE TABLE tb_bas_employee (
    emp_id INT AUTO_INCREMENT PRIMARY KEY COMMENT '員工代碼（PK）',
    emp_code VARCHAR(20) UNIQUE NOT NULL COMMENT '員工工號（UK）',
    emp_name VARCHAR(50) NOT NULL COMMENT '員工姓名',
    emp_email VARCHAR(50) COMMENT '電子郵件',
    emp_phone VARCHAR(20) COMMENT '聯絡電話',
    dept_id INT NOT NULL COMMENT '所屬部門代碼（FK）',
    job_title VARCHAR(100) COMMENT '職稱',
    hire_date DATE COMMENT '到職日',
    resign_date DATE COMMENT '離職日',
    is_active TINYINT NOT NULL COMMENT '是否在職',
    create_time DATETIME NOT NULL COMMENT '建檔時間',
    create_user VARCHAR(20) NOT NULL COMMENT '建檔人員',
    update_time DATETIME COMMENT '最後更新時間',
    update_user VARCHAR(20) COMMENT '最後更新人員',
    CONSTRAINT fk_emp_dept FOREIGN KEY (dept_id) REFERENCES tb_bas_department(dept_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='員工基本資料';
