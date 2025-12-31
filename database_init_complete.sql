-- ============================================
-- 汽车维修管理系统 - 完整数据库脚本
-- 版本: 2.0 优化版
-- ============================================

-- 创建数据库
CREATE DATABASE IF NOT EXISTS carrepair_system 
    DEFAULT CHARACTER SET utf8mb4 
    COLLATE utf8mb4_unicode_ci;

USE carrepair_system;

-- 删除已存在的表(按依赖关系倒序删除)
DROP TABLE IF EXISTS customer_vehicles;
DROP TABLE IF EXISTS customer_feedback;
DROP TABLE IF EXISTS order_details;
DROP TABLE IF EXISTS repair_orders;
DROP TABLE IF EXISTS repairs;
DROP TABLE IF EXISTS mechanics;
DROP TABLE IF EXISTS vehicles;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS parts_inventory;

-- ============================================
-- 1. 用户表(基础认证表)
-- ============================================
CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '用户ID',
    username VARCHAR(50) NOT NULL UNIQUE COMMENT '用户名(登录账号)',
    password VARCHAR(255) NOT NULL COMMENT '密码(明文)',
    role ENUM('admin', 'mechanic', 'customer') NOT NULL COMMENT '角色:管理员/维修人员/客户',
    created_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    status TINYINT DEFAULT 1 COMMENT '状态:1-启用,0-禁用',
    INDEX idx_username (username),
    INDEX idx_role (role)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户认证表';

-- ============================================
-- 2. 客户表
-- ============================================
CREATE TABLE customers (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '客户ID',
    user_id INT COMMENT '关联用户ID(可登录的客户)',
    name VARCHAR(100) NOT NULL COMMENT '客户姓名',
    gender ENUM('男', '女') NOT NULL COMMENT '性别',
    id_card VARCHAR(20) NOT NULL UNIQUE COMMENT '身份证号(唯一)',
    phone VARCHAR(20) COMMENT '联系电话',
    email VARCHAR(100) COMMENT '邮箱',
    created_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE SET NULL,
    INDEX idx_id_card (id_card),
    INDEX idx_phone (phone),
    INDEX idx_user_id (user_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='客户信息表';

-- ============================================
-- 3. 车辆表
-- ============================================
CREATE TABLE vehicles (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '车辆ID',
    model VARCHAR(100) NOT NULL COMMENT '车辆型号',
    license_plate VARCHAR(20) NOT NULL UNIQUE COMMENT '车牌号(唯一)',
    color VARCHAR(20) COMMENT '颜色',
    registration_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '登记时间',
    customer_id INT COMMENT '主要所属客户ID(冗余字段,方便查询)',
    created_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    FOREIGN KEY (customer_id) REFERENCES customers(id) ON DELETE SET NULL,
    INDEX idx_license_plate (license_plate),
    INDEX idx_customer_id (customer_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='车辆信息表';

-- ============================================
-- 4. 客户-车辆关联表(支持一对多关系)
-- ============================================
CREATE TABLE customer_vehicles (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '关联ID',
    customer_id INT NOT NULL COMMENT '客户ID',
    vehicle_id INT NOT NULL COMMENT '车辆ID',
    created_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '关联时间',
    is_primary TINYINT DEFAULT 0 COMMENT '是否主车辆:1-是,0-否',
    FOREIGN KEY (customer_id) REFERENCES customers(id) ON DELETE CASCADE,
    FOREIGN KEY (vehicle_id) REFERENCES vehicles(id) ON DELETE CASCADE,
    UNIQUE KEY unique_customer_vehicle (customer_id, vehicle_id),
    INDEX idx_customer (customer_id),
    INDEX idx_vehicle (vehicle_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='客户车辆关联表';

-- ============================================
-- 5. 维修人员表
-- ============================================
CREATE TABLE mechanics (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '维修人员ID',
    employee_id VARCHAR(50) NOT NULL UNIQUE COMMENT '工号(唯一)',
    name VARCHAR(100) NOT NULL COMMENT '姓名',
    gender ENUM('男', '女') NOT NULL COMMENT '性别',
    id_card VARCHAR(20) NOT NULL UNIQUE COMMENT '身份证号(唯一)',
    experience_years INT DEFAULT 0 COMMENT '工龄(年)',
    phone VARCHAR(20) COMMENT '联系电话',
    created_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    status TINYINT DEFAULT 1 COMMENT '状态:1-在职,0-离职',
    INDEX idx_employee_id (employee_id),
    INDEX idx_id_card (id_card)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='维修人员信息表';

-- ============================================
-- 6. 维修信息表
-- ============================================
CREATE TABLE repairs (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '维修记录ID',
    license_plate VARCHAR(20) NOT NULL COMMENT '车牌号',
    repair_id VARCHAR(50) NOT NULL UNIQUE COMMENT '维修编号(唯一)',
    status ENUM('待接车', '维修中', '已完成', '已取消') DEFAULT '待接车' COMMENT '维修状态',
    fault_description TEXT COMMENT '故障描述',
    mechanic_id INT COMMENT '负责维修人员ID',
    created_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    FOREIGN KEY (mechanic_id) REFERENCES mechanics(id) ON DELETE SET NULL,
    INDEX idx_repair_id (repair_id),
    INDEX idx_license_plate (license_plate),
    INDEX idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='维修信息表';

-- ============================================
-- 7. 零件库存表
-- ============================================
CREATE TABLE parts_inventory (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '零件ID',
    part_number VARCHAR(50) NOT NULL UNIQUE COMMENT '零件编号(唯一)',
    part_name VARCHAR(100) NOT NULL COMMENT '零件名称',
    remaining_quantity INT DEFAULT 0 COMMENT '剩余数量',
    category VARCHAR(50) COMMENT '分类',
    description TEXT COMMENT '简介',
    unit_price DECIMAL(10, 2) DEFAULT 0.00 COMMENT '单价',
    created_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    INDEX idx_part_number (part_number),
    INDEX idx_category (category)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='零件库存表';

-- ============================================
-- 8. 维修订单主表
-- ============================================
CREATE TABLE repair_orders (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '订单ID',
    order_id VARCHAR(50) NOT NULL UNIQUE COMMENT '订单编号(唯一)',
    license_plate VARCHAR(20) NOT NULL COMMENT '车牌号',
    customer_id INT COMMENT '客户ID',
    mechanic_id INT COMMENT '维修人员ID',
    total_amount DECIMAL(10, 2) DEFAULT 0.00 COMMENT '订单总金额',
    repair_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '维修时间',
    created_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    status ENUM('待支付', '已支付', '已完成', '已取消') DEFAULT '待支付' COMMENT '订单状态',
    FOREIGN KEY (customer_id) REFERENCES customers(id) ON DELETE SET NULL,
    FOREIGN KEY (mechanic_id) REFERENCES mechanics(id) ON DELETE SET NULL,
    INDEX idx_order_id (order_id),
    INDEX idx_license_plate (license_plate),
    INDEX idx_customer_id (customer_id),
    INDEX idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='维修订单主表';

-- ============================================
-- 9. 订单明细表
-- ============================================
CREATE TABLE order_details (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '明细ID',
    repair_order_id INT NOT NULL COMMENT '维修订单ID',
    part_id INT COMMENT '零件ID',
    part_name VARCHAR(100) NOT NULL COMMENT '零件名称',
    quantity INT DEFAULT 1 COMMENT '数量',
    unit_price DECIMAL(10, 2) DEFAULT 0.00 COMMENT '单价',
    total_price DECIMAL(10, 2) GENERATED ALWAYS AS (quantity * unit_price) STORED COMMENT '小计(自动计算)',
    FOREIGN KEY (repair_order_id) REFERENCES repair_orders(id) ON DELETE CASCADE,
    FOREIGN KEY (part_id) REFERENCES parts_inventory(id) ON DELETE SET NULL,
    INDEX idx_repair_order_id (repair_order_id),
    INDEX idx_part_id (part_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='订单明细表';

-- ============================================
-- 10. 客户反馈评价表
-- ============================================
CREATE TABLE customer_feedback (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '反馈ID',
    customer_id INT COMMENT '客户ID',
    repair_order_id INT COMMENT '关联订单ID',
    message TEXT COMMENT '留言内容',
    satisfaction_score TINYINT CHECK (satisfaction_score >= 1 AND satisfaction_score <= 5) COMMENT '满意度(1-5星)',
    created_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    reply TEXT COMMENT '管理员回复',
    reply_time TIMESTAMP NULL COMMENT '回复时间',
    FOREIGN KEY (customer_id) REFERENCES customers(id) ON DELETE CASCADE,
    FOREIGN KEY (repair_order_id) REFERENCES repair_orders(id) ON DELETE SET NULL,
    INDEX idx_customer_id (customer_id),
    INDEX idx_created_time (created_time)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='客户反馈评价表';

-- ============================================
-- 初始化数据
-- ============================================

-- 插入默认用户(密码都是: 123456)
INSERT INTO users (username, password, role, status) VALUES 
    ('admin', '123456', 'admin', 1),
    ('mechanic001', '123456', 'mechanic', 1),
    ('customer001', '123456', 'customer', 1);

-- 插入测试客户数据
INSERT INTO customers (user_id, name, gender, id_card, phone, email) VALUES
    (3, '张三', '男', '110101199001011234', '13800138000', 'zhangsan@example.com'),
    (NULL, '李四', '女', '110101199002022345', '13800138001', 'lisi@example.com');

-- 插入测试维修人员数据
INSERT INTO mechanics (employee_id, name, gender, id_card, experience_years, phone, status) VALUES
    ('M001', '王师傅', '男', '110101198001013456', 15, '13900139000', 1),
    ('M002', '赵师傅', '男', '110101198502024567', 10, '13900139001', 1);

-- 插入测试车辆数据
INSERT INTO vehicles (model, license_plate, color, customer_id) VALUES
    ('本田雅阁', '京A12345', '白色', 1),
    ('丰田凯美瑞', '京B67890', '黑色', 2);

-- 插入客户车辆关联
INSERT INTO customer_vehicles (customer_id, vehicle_id, is_primary) VALUES
    (1, 1, 1),
    (2, 2, 1);

-- 插入测试零件库存
INSERT INTO parts_inventory (part_number, part_name, remaining_quantity, category, unit_price, description) VALUES
    ('P001', '机油滤清器', 100, '滤清器', 25.00, '适用于多种车型'),
    ('P002', '空气滤清器', 80, '滤清器', 30.00, '高效过滤'),
    ('P003', '刹车片', 50, '刹车系统', 150.00, '前刹车片'),
    ('P004', '火花塞', 120, '点火系统', 20.00, '铱金火花塞'),
    ('P005', '雨刷片', 60, '外部配件', 35.00, '无骨雨刷');

-- ============================================
-- 数据库优化建议
-- ============================================
-- 1. 定期分析表: ANALYZE TABLE table_name;
-- 2. 定期优化表: OPTIMIZE TABLE table_name;
-- 3. 监控慢查询日志
-- 4. 合理使用索引,避免过多索引
-- 5. 定期备份数据库

-- ============================================
-- 常用查询示例
-- ============================================

-- 查询客户的所有车辆
-- SELECT v.* FROM vehicles v
-- INNER JOIN customer_vehicles cv ON v.id = cv.vehicle_id
-- WHERE cv.customer_id = ?;

-- 查询订单及其明细
-- SELECT ro.*, od.*, p.part_name 
-- FROM repair_orders ro
-- LEFT JOIN order_details od ON ro.id = od.repair_order_id
-- LEFT JOIN parts_inventory p ON od.part_id = p.id
-- WHERE ro.order_id = ?;

-- 统计维修人员工作量
-- SELECT m.name, COUNT(r.id) as repair_count
-- FROM mechanics m
-- LEFT JOIN repairs r ON m.id = r.mechanic_id
-- GROUP BY m.id, m.name
-- ORDER BY repair_count DESC;
