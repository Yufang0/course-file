use yf_crouse;

CREATE TABLE tb_bas_department (
    dept_id INT AUTO_INCREMENT PRIMARY KEY COMMENT '部門ID（PK）',
    parent_dept_id INT COMMENT '上層部門代碼（FK）',
    dept_code VARCHAR(20) UNIQUE COMMENT '部門代碼（UK）',
    dept_name VARCHAR(100) NOT NULL COMMENT '部門名稱',
    dept_level VARCHAR(10) COMMENT '部門層級（BI、BU、LOB）',
    manager_emp_id INT COMMENT '部門主管（FK）',
    is_active TINYINT NOT NULL COMMENT '是否啟用',
    create_time DATETIME NOT NULL COMMENT '建檔時間',
    create_user VARCHAR(20) NOT NULL COMMENT '建檔人員',
    update_time DATETIME COMMENT '最後更新時間',
    update_user VARCHAR(20) COMMENT '最後更新人員'
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='部門基本資料';

-- 外鍵參考可以補上（如果 tb_bas_employee 已存在）
ALTER TABLE tb_bas_department
  ADD CONSTRAINT fk_parent_dept FOREIGN KEY (parent_dept_id) REFERENCES tb_bas_department(dept_id),
  ADD CONSTRAINT fk_manager_emp FOREIGN KEY (manager_emp_id) REFERENCES tb_bas_employee(emp_id);

ALTER TABLE tb_bas_department
