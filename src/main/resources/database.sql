-- 汽车维修管理系统数据库表结构
-- 用户角色表
CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    role ENUM('admin', 'mechanic', 'customer') NOT NULL,
    created_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 客户表
CREATE TABLE customers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    name VARCHAR(100) NOT NULL,
    gender ENUM('男', '女') NOT NULL,
    id_card VARCHAR(20) NOT NULL UNIQUE,
    phone VARCHAR(20),
    email VARCHAR(100),
    created_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE SET NULL
);

-- 车辆表
CREATE TABLE vehicles (
    id INT PRIMARY KEY AUTO_INCREMENT,
    model VARCHAR(100) NOT NULL,
    license_plate VARCHAR(20) NOT NULL UNIQUE,
    color VARCHAR(20),
    registration_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    customer_id INT,
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

-- 维修人员表
CREATE TABLE mechanics (
    id INT PRIMARY KEY AUTO_INCREMENT,
    employee_id VARCHAR(50) NOT NULL UNIQUE,
    name VARCHAR(100) NOT NULL,
    gender ENUM('男', '女') NOT NULL,
    id_card VARCHAR(20) NOT NULL UNIQUE,
    experience_years INT DEFAULT 0,
    phone VARCHAR(20),
    created_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 维修信息表
CREATE TABLE repairs (
    id INT PRIMARY KEY AUTO_INCREMENT,
    license_plate VARCHAR(20) NOT NULL,
    repair_id VARCHAR(50) NOT NULL UNIQUE,
    status ENUM('待接车', '维修中', '已完成', '已取消') DEFAULT '待接车',
    fault_description TEXT,
    created_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- 订单主表
CREATE TABLE repair_orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_id VARCHAR(50) NOT NULL UNIQUE,
    license_plate VARCHAR(20) NOT NULL,
    total_amount DECIMAL(10, 2) DEFAULT 0.00,
    repair_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    created_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 订单明细表
CREATE TABLE order_details (
    id INT PRIMARY KEY AUTO_INCREMENT,
    repair_order_id INT NOT NULL,
    part_id INT,
    part_name VARCHAR(100) NOT NULL,
    quantity INT DEFAULT 1,
    unit_price DECIMAL(10, 2) DEFAULT 0.00,
    total_price DECIMAL(10, 2) GENERATED ALWAYS AS (quantity * unit_price) STORED,
    FOREIGN KEY (repair_order_id) REFERENCES repair_orders(id) ON DELETE CASCADE,
    FOREIGN KEY (part_id) REFERENCES parts_inventory(id) ON DELETE SET NULL
);

-- 零件库存表
CREATE TABLE parts_inventory (
    id INT PRIMARY KEY AUTO_INCREMENT,
    part_number VARCHAR(50) NOT NULL UNIQUE,
    part_name VARCHAR(100) NOT NULL,
    remaining_quantity INT DEFAULT 0,
    category VARCHAR(50),
    description TEXT,
    created_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 客户反馈评价表
CREATE TABLE customer_feedback (
    id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    message TEXT,
    satisfaction_score TINYINT CHECK (satisfaction_score >= 1 AND satisfaction_score <= 5),
    created_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

-- 客户车辆关联表(客户一对多车辆)
CREATE TABLE customer_vehicles (
    id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    vehicle_id INT NOT NULL,
    created_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (customer_id) REFERENCES customers(id) ON DELETE CASCADE,
    FOREIGN KEY (vehicle_id) REFERENCES vehicles(id) ON DELETE CASCADE,
    UNIQUE KEY unique_customer_vehicle (customer_id, vehicle_id)
);

-- 插入初始管理员用户
INSERT INTO users (username, password, role) VALUES ('admin', '123456', 'admin');

-- 插入测试数据（可选）
INSERT INTO users (username, password, role) VALUES 
    ('mechanic001', '123456', 'mechanic'),
    ('customer001', '123456', 'customer');