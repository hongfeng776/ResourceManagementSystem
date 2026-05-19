-- =============================================
-- HRMS 人力资源管理系统数据库脚本
-- 数据库版本: MySQL 8.0+
-- 创建日期: 2024
-- =============================================

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- 创建数据库
CREATE DATABASE IF NOT EXISTS hrms DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;

USE hrms;

-- =============================================
-- 1. 部门表 (sys_department)
-- =============================================
DROP TABLE IF EXISTS sys_department;
CREATE TABLE sys_department (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '部门ID',
    parent_id BIGINT DEFAULT 0 COMMENT '上级部门ID',
    dept_name VARCHAR(50) NOT NULL COMMENT '部门名称',
    dept_code VARCHAR(20) COMMENT '部门编码',
    leader VARCHAR(20) COMMENT '负责人',
    phone VARCHAR(20) COMMENT '联系电话',
    email VARCHAR(50) COMMENT '邮箱',
    sort INT DEFAULT 0 COMMENT '排序',
    status TINYINT DEFAULT 1 COMMENT '状态：0-禁用，1-启用',
    remark VARCHAR(500) COMMENT '备注',
    create_by VARCHAR(64) DEFAULT '' COMMENT '创建者',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_by VARCHAR(64) DEFAULT '' COMMENT '更新者',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    is_deleted TINYINT DEFAULT 0 COMMENT '删除标志：0-未删除，1-已删除',
    INDEX idx_parent_id (parent_id),
    INDEX idx_dept_name (dept_name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='部门表';

-- =============================================
-- 2. 职位表 (sys_position)
-- =============================================
DROP TABLE IF EXISTS sys_position;
CREATE TABLE sys_position (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '职位ID',
    position_name VARCHAR(50) NOT NULL COMMENT '职位名称',
    position_code VARCHAR(20) COMMENT '职位编码',
    dept_id BIGINT COMMENT '所属部门ID',
    sort INT DEFAULT 0 COMMENT '排序',
    status TINYINT DEFAULT 1 COMMENT '状态：0-禁用，1-启用',
    remark VARCHAR(500) COMMENT '备注',
    create_by VARCHAR(64) DEFAULT '' COMMENT '创建者',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_by VARCHAR(64) DEFAULT '' COMMENT '更新者',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    is_deleted TINYINT DEFAULT 0 COMMENT '删除标志：0-未删除，1-已删除',
    INDEX idx_dept_id (dept_id),
    FOREIGN KEY (dept_id) REFERENCES sys_department(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='职位表';

-- =============================================
-- 3. 员工表 (hr_employee)
-- =============================================
DROP TABLE IF EXISTS hr_employee;
CREATE TABLE hr_employee (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '员工ID',
    employee_no VARCHAR(20) UNIQUE NOT NULL COMMENT '员工编号',
    name VARCHAR(20) NOT NULL COMMENT '姓名',
    gender TINYINT COMMENT '性别：0-男，1-女',
    birthday DATE COMMENT '出生日期',
    id_card VARCHAR(18) COMMENT '身份证号',
    phone VARCHAR(20) COMMENT '手机号',
    email VARCHAR(50) COMMENT '邮箱',
    address VARCHAR(200) COMMENT '居住地址',
    avatar VARCHAR(255) COMMENT '头像',
    dept_id BIGINT COMMENT '所属部门ID',
    position_id BIGINT COMMENT '职位ID',
    entry_date DATE COMMENT '入职日期',
    probation INT COMMENT '试用期（月）',
    regularization_date DATE COMMENT '转正日期',
    work_status TINYINT DEFAULT 1 COMMENT '在职状态：1-在职，2-离职，3-休假',
    leave_date DATE COMMENT '离职日期',
    bank_card VARCHAR(30) COMMENT '银行卡号',
    bank_name VARCHAR(50) COMMENT '开户行',
    emergency_contact VARCHAR(20) COMMENT '紧急联系人',
    emergency_phone VARCHAR(20) COMMENT '紧急联系电话',
    marital_status TINYINT COMMENT '婚姻状况：0-未婚，1-已婚',
    education TINYINT COMMENT '学历：1-高中，2-大专，3-本科，4-硕士，5-博士',
    major VARCHAR(50) COMMENT '专业',
    graduation_date DATE COMMENT '毕业日期',
    school VARCHAR(100) COMMENT '毕业院校',
    remark VARCHAR(500) COMMENT '备注',
    create_by VARCHAR(64) DEFAULT '' COMMENT '创建者',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_by VARCHAR(64) DEFAULT '' COMMENT '更新者',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    is_deleted TINYINT DEFAULT 0 COMMENT '删除标志：0-未删除，1-已删除',
    INDEX idx_dept_id (dept_id),
    INDEX idx_position_id (position_id),
    INDEX idx_employee_no (employee_no),
    FOREIGN KEY (dept_id) REFERENCES sys_department(id),
    FOREIGN KEY (position_id) REFERENCES sys_position(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='员工表';

-- =============================================
-- 4. 用户表 (sys_user)
-- =============================================
DROP TABLE IF EXISTS sys_user;
CREATE TABLE sys_user (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '用户ID',
    username VARCHAR(30) UNIQUE NOT NULL COMMENT '用户名',
    password VARCHAR(100) NOT NULL COMMENT '密码',
    employee_id BIGINT COMMENT '关联员工ID',
    dept_id BIGINT COMMENT '所属部门ID',
    nickname VARCHAR(30) COMMENT '昵称',
    email VARCHAR(50) COMMENT '邮箱',
    phone VARCHAR(20) COMMENT '手机号',
    gender TINYINT COMMENT '性别：0-男，1-女',
    avatar VARCHAR(255) COMMENT '头像地址',
    user_type TINYINT DEFAULT 0 COMMENT '用户类型：0-系统用户',
    status TINYINT DEFAULT 1 COMMENT '状态：0-禁用，1-启用',
    login_ip VARCHAR(128) COMMENT '最后登录IP',
    login_date DATETIME COMMENT '最后登录时间',
    pwd_update_date DATETIME COMMENT '密码最后更新时间',
    remark VARCHAR(500) COMMENT '备注',
    create_by VARCHAR(64) DEFAULT '' COMMENT '创建者',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_by VARCHAR(64) DEFAULT '' COMMENT '更新者',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    is_deleted TINYINT DEFAULT 0 COMMENT '删除标志：0-未删除，1-已删除',
    INDEX idx_username (username),
    INDEX idx_employee_id (employee_id),
    FOREIGN KEY (employee_id) REFERENCES hr_employee(id),
    FOREIGN KEY (dept_id) REFERENCES sys_department(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户信息表';

-- =============================================
-- 5. 角色表 (sys_role)
-- =============================================
DROP TABLE IF EXISTS sys_role;
CREATE TABLE sys_role (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '角色ID',
    role_name VARCHAR(30) NOT NULL COMMENT '角色名称',
    role_key VARCHAR(100) NOT NULL COMMENT '角色权限字符串',
    sort INT DEFAULT 0 COMMENT '排序',
    data_scope TINYINT DEFAULT 1 COMMENT '数据范围：1-全部，2-自定义，3-本部门，4-本部门及以下',
    status TINYINT DEFAULT 1 COMMENT '状态：0-禁用，1-启用',
    remark VARCHAR(500) COMMENT '备注',
    create_by VARCHAR(64) DEFAULT '' COMMENT '创建者',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_by VARCHAR(64) DEFAULT '' COMMENT '更新者',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    is_deleted TINYINT DEFAULT 0 COMMENT '删除标志：0-未删除，1-已删除',
    UNIQUE KEY uk_role_key (role_key)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='角色信息表';

-- =============================================
-- 6. 菜单表 (sys_menu)
-- =============================================
DROP TABLE IF EXISTS sys_menu;
CREATE TABLE sys_menu (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '菜单ID',
    menu_name VARCHAR(50) NOT NULL COMMENT '菜单名称',
    parent_id BIGINT DEFAULT 0 COMMENT '父菜单ID',
    order_num INT DEFAULT 0 COMMENT '显示顺序',
    path VARCHAR(200) DEFAULT '' COMMENT '路由地址',
    component VARCHAR(255) DEFAULT '' COMMENT '组件路径',
    query_param VARCHAR(255) DEFAULT '' COMMENT '路由参数',
    is_frame TINYINT DEFAULT 1 COMMENT '是否为外链：0-是，1-否',
    is_cache TINYINT DEFAULT 0 COMMENT '是否缓存：0-缓存，1-不缓存',
    menu_type TINYINT DEFAULT '' COMMENT '菜单类型：M-目录，C-菜单，F-按钮',
    visible TINYINT DEFAULT 0 COMMENT '菜单状态：0-显示，1-隐藏',
    status TINYINT DEFAULT 0 COMMENT '菜单状态：0-正常，1-停用',
    perms VARCHAR(100) DEFAULT '' COMMENT '权限标识',
    icon VARCHAR(100) DEFAULT '#' COMMENT '菜单图标',
    remark VARCHAR(500) DEFAULT '' COMMENT '备注',
    create_by VARCHAR(64) DEFAULT '' COMMENT '创建者',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_by VARCHAR(64) DEFAULT '' COMMENT '更新者',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    is_deleted TINYINT DEFAULT 0 COMMENT '删除标志：0-未删除，1-已删除',
    INDEX idx_parent_id (parent_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='菜单权限表';

-- =============================================
-- 7. 用户角色关联表 (sys_user_role)
-- =============================================
DROP TABLE IF EXISTS sys_user_role;
CREATE TABLE sys_user_role (
    user_id BIGINT NOT NULL COMMENT '用户ID',
    role_id BIGINT NOT NULL COMMENT '角色ID',
    PRIMARY KEY (user_id, role_id),
    FOREIGN KEY (user_id) REFERENCES sys_user(id),
    FOREIGN KEY (role_id) REFERENCES sys_role(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户和角色关联表';

-- =============================================
-- 8. 角色菜单关联表 (sys_role_menu)
-- =============================================
DROP TABLE IF EXISTS sys_role_menu;
CREATE TABLE sys_role_menu (
    role_id BIGINT NOT NULL COMMENT '角色ID',
    menu_id BIGINT NOT NULL COMMENT '菜单ID',
    PRIMARY KEY (role_id, menu_id),
    FOREIGN KEY (role_id) REFERENCES sys_role(id),
    FOREIGN KEY (menu_id) REFERENCES sys_menu(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='角色和菜单关联表';

-- =============================================
-- 9. 考勤记录表 (hr_attendance)
-- =============================================
DROP TABLE IF EXISTS hr_attendance;
CREATE TABLE hr_attendance (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '考勤ID',
    employee_id BIGINT NOT NULL COMMENT '员工ID',
    attendance_date DATE NOT NULL COMMENT '考勤日期',
    check_in_time DATETIME COMMENT '签到时间',
    check_out_time DATETIME COMMENT '签退时间',
    work_hours DECIMAL(4,2) COMMENT '工作时长（小时）',
    attendance_status TINYINT COMMENT '考勤状态：1-正常，2-迟到，3-早退，4-缺勤，5-加班',
    remark VARCHAR(500) COMMENT '备注',
    create_by VARCHAR(64) DEFAULT '' COMMENT '创建者',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_by VARCHAR(64) DEFAULT '' COMMENT '更新者',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    is_deleted TINYINT DEFAULT 0 COMMENT '删除标志：0-未删除，1-已删除',
    INDEX idx_employee_id (employee_id),
    INDEX idx_attendance_date (attendance_date),
    FOREIGN KEY (employee_id) REFERENCES hr_employee(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='考勤记录表';

-- =============================================
-- 10. 薪资表 (hr_salary)
-- =============================================
DROP TABLE IF EXISTS hr_salary;
CREATE TABLE hr_salary (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '薪资ID',
    employee_id BIGINT NOT NULL COMMENT '员工ID',
    salary_month VARCHAR(7) NOT NULL COMMENT '薪资月份：YYYY-MM',
    basic_salary DECIMAL(10,2) DEFAULT 0 COMMENT '基本工资',
    performance_bonus DECIMAL(10,2) DEFAULT 0 COMMENT '绩效奖金',
    overtime_pay DECIMAL(10,2) DEFAULT 0 COMMENT '加班费',
    subsidy DECIMAL(10,2) DEFAULT 0 COMMENT '补贴',
    deduction DECIMAL(10,2) DEFAULT 0 COMMENT '扣款',
    social_security DECIMAL(10,2) DEFAULT 0 COMMENT '社保',
    housing_fund DECIMAL(10,2) DEFAULT 0 COMMENT '公积金',
    personal_tax DECIMAL(10,2) DEFAULT 0 COMMENT '个人所得税',
    actual_salary DECIMAL(10,2) DEFAULT 0 COMMENT '实发工资',
    payment_status TINYINT DEFAULT 0 COMMENT '发放状态：0-未发放，1-已发放',
    payment_date DATETIME COMMENT '发放时间',
    remark VARCHAR(500) COMMENT '备注',
    create_by VARCHAR(64) DEFAULT '' COMMENT '创建者',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_by VARCHAR(64) DEFAULT '' COMMENT '更新者',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    is_deleted TINYINT DEFAULT 0 COMMENT '删除标志：0-未删除，1-已删除',
    INDEX idx_employee_id (employee_id),
    INDEX idx_salary_month (salary_month),
    FOREIGN KEY (employee_id) REFERENCES hr_employee(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='薪资表';

-- =============================================
-- 11. 请假申请表 (hr_leave)
-- =============================================
DROP TABLE IF EXISTS hr_leave;
CREATE TABLE hr_leave (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '请假ID',
    employee_id BIGINT NOT NULL COMMENT '员工ID',
    leave_type TINYINT NOT NULL COMMENT '请假类型：1-事假，2-病假，3-年假，4-婚假，5-产假',
    start_time DATETIME NOT NULL COMMENT '开始时间',
    end_time DATETIME NOT NULL COMMENT '结束时间',
    leave_days DECIMAL(4,1) NOT NULL COMMENT '请假天数',
    reason VARCHAR(500) NOT NULL COMMENT '请假原因',
    status TINYINT DEFAULT 0 COMMENT '状态：0-待审批，1-已同意，2-已拒绝',
    approval_by BIGINT COMMENT '审批人ID',
    approval_time DATETIME COMMENT '审批时间',
    approval_remark VARCHAR(500) COMMENT '审批备注',
    remark VARCHAR(500) COMMENT '备注',
    create_by VARCHAR(64) DEFAULT '' COMMENT '创建者',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_by VARCHAR(64) DEFAULT '' COMMENT '更新者',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    is_deleted TINYINT DEFAULT 0 COMMENT '删除标志：0-未删除，1-已删除',
    INDEX idx_employee_id (employee_id),
    FOREIGN KEY (employee_id) REFERENCES hr_employee(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='请假申请表';

-- =============================================
-- 初始化数据
-- =============================================

-- 插入部门数据
INSERT INTO sys_department (id, parent_id, dept_name, dept_code, leader, phone, email, sort, status) VALUES
(1, 0, '总公司', 'HQ', '张总', '13800000001', 'ceo@company.com', 1, 1),
(2, 1, '技术部', 'TECH', '李经理', '13800000002', 'tech@company.com', 1, 1),
(3, 1, '产品部', 'PROD', '王经理', '13800000003', 'product@company.com', 2, 1),
(4, 1, '市场部', 'MKT', '赵经理', '13800000004', 'market@company.com', 3, 1),
(5, 1, '人事部', 'HR', '钱经理', '13800000005', 'hr@company.com', 4, 1),
(6, 1, '财务部', 'FIN', '孙经理', '13800000006', 'finance@company.com', 5, 1);

-- 插入职位数据
INSERT INTO sys_position (id, position_name, position_code, dept_id, sort, status) VALUES
(1, '总经理', 'CEO', 1, 1, 1),
(2, '技术总监', 'CTO', 2, 1, 1),
(3, '高级工程师', 'SENIOR_DEV', 2, 2, 1),
(4, '中级工程师', 'MID_DEV', 2, 3, 1),
(5, '初级工程师', 'JUNIOR_DEV', 2, 4, 1),
(6, '产品经理', 'PM', 3, 1, 1),
(7, '产品专员', 'PA', 3, 2, 1),
(8, '市场经理', 'MKT_MGR', 4, 1, 1),
(9, '市场专员', 'MKT_SPE', 4, 2, 1),
(10, '人事经理', 'HR_MGR', 5, 1, 1),
(11, 'HR专员', 'HR_SPE', 5, 2, 1),
(12, '财务经理', 'FIN_MGR', 6, 1, 1),
(13, '会计', 'ACC', 6, 2, 1),
(14, '出纳', 'CASH', 6, 3, 1);

-- 插入员工数据
INSERT INTO hr_employee (id, employee_no, name, gender, phone, email, dept_id, position_id, entry_date, work_status, education) VALUES
(1, 'EMP001', '张总', 0, '13800000001', 'ceo@company.com', 1, 1, '2020-01-01', 1, 5),
(2, 'EMP002', '李经理', 0, '13800000002', 'cto@company.com', 2, 2, '2020-02-01', 1, 4),
(3, 'EMP003', '王工程师', 0, '13800000007', 'wang@company.com', 2, 3, '2021-03-15', 1, 3),
(4, 'EMP004', '赵工程师', 1, '13800000008', 'zhao@company.com', 2, 4, '2022-05-20', 1, 3),
(5, 'EMP005', '钱经理', 1, '13800000005', 'hr@company.com', 5, 10, '2020-06-01', 1, 3);

-- 插入管理员用户 (密码: admin123)
INSERT INTO sys_user (id, username, password, employee_id, dept_id, nickname, email, phone, gender, status) VALUES
(1, 'admin', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', 1, 1, '系统管理员', 'admin@company.com', '13800000000', 0, 1);

-- 插入角色数据
INSERT INTO sys_role (id, role_name, role_key, sort, data_scope, status) VALUES
(1, '超级管理员', 'admin', 1, 1, 1),
(2, '部门经理', 'manager', 2, 3, 1),
(3, '普通员工', 'employee', 3, 4, 1);

-- 插入用户角色关联
INSERT INTO sys_user_role (user_id, role_id) VALUES (1, 1);

-- 插入菜单数据
INSERT INTO sys_menu (id, menu_name, parent_id, order_num, path, component, menu_type, visible, status, perms, icon) VALUES
(1, '系统管理', 0, 1, 'system', '', 'M', 0, 0, '', 'setting'),
(2, '用户管理', 1, 1, 'user', 'system/user/index', 'C', 0, 0, 'system:user:list', 'user'),
(3, '角色管理', 1, 2, 'role', 'system/role/index', 'C', 0, 0, 'system:role:list', 'peoples'),
(4, '菜单管理', 1, 3, 'menu', 'system/menu/index', 'C', 0, 0, 'system:menu:list', 'tree-table'),
(5, '部门管理', 1, 4, 'department', 'system/department/index', 'C', 0, 0, 'system:dept:list', 'tree'),
(6, '人事管理', 0, 2, 'hr', '', 'M', 0, 0, '', 'user'),
(7, '员工管理', 6, 1, 'employee', 'hr/employee/index', 'C', 0, 0, 'hr:employee:list', 'peoples'),
(8, '考勤管理', 6, 2, 'attendance', 'hr/attendance/index', 'C', 0, 0, 'hr:attendance:list', 'calendar'),
(9, '薪资管理', 6, 3, 'salary', 'hr/salary/index', 'C', 0, 0, 'hr:salary:list', 'money'),
(10, '请假管理', 6, 4, 'leave', 'hr/leave/index', 'C', 0, 0, 'hr:leave:list', 'documentation');

SET FOREIGN_KEY_CHECKS = 1;
