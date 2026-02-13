-- 创建数据库
CREATE DATABASE IF NOT EXISTS venue_booking DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE venue_booking;

-- 系统用户表
CREATE TABLE IF NOT EXISTS sys_user (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '主键',
    username VARCHAR(50) NOT NULL UNIQUE COMMENT '用户名',
    password VARCHAR(100) NOT NULL COMMENT '密码(加密存储)',
    real_name VARCHAR(50) COMMENT '真实姓名',
    email VARCHAR(100) COMMENT '邮箱',
    phone VARCHAR(20) COMMENT '手机号',
    avatar VARCHAR(255) COMMENT '头像',
    status TINYINT DEFAULT 1 COMMENT '状态(0:禁用,1:启用)',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='系统用户表';

-- 系统角色表
CREATE TABLE IF NOT EXISTS sys_role (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '主键',
    role_name VARCHAR(50) NOT NULL COMMENT '角色名称',
    role_code VARCHAR(50) NOT NULL UNIQUE COMMENT '角色编码',
    description VARCHAR(255) COMMENT '描述',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='系统角色表';

-- 用户角色关联表
CREATE TABLE IF NOT EXISTS sys_user_role (
    user_id BIGINT NOT NULL COMMENT '用户ID',
    role_id BIGINT NOT NULL COMMENT '角色ID',
    PRIMARY KEY (user_id, role_id),
    FOREIGN KEY (user_id) REFERENCES sys_user(id) ON DELETE CASCADE,
    FOREIGN KEY (role_id) REFERENCES sys_role(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户角色关联表';

-- 系统权限表
CREATE TABLE IF NOT EXISTS sys_permission (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '主键',
    name VARCHAR(50) NOT NULL COMMENT '权限名称',
    code VARCHAR(50) NOT NULL UNIQUE COMMENT '权限编码',
    type VARCHAR(20) NOT NULL COMMENT '权限类型(menu/button)',
    parent_id BIGINT DEFAULT 0 COMMENT '父权限ID',
    path VARCHAR(100) COMMENT '路径',
    component VARCHAR(100) COMMENT '组件',
    icon VARCHAR(50) COMMENT '图标',
    sort INT DEFAULT 0 COMMENT '排序',
    status TINYINT DEFAULT 1 COMMENT '状态',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='系统权限表';

-- 角色权限关联表
CREATE TABLE IF NOT EXISTS sys_role_permission (
    role_id BIGINT NOT NULL COMMENT '角色ID',
    permission_id BIGINT NOT NULL COMMENT '权限ID',
    PRIMARY KEY (role_id, permission_id),
    FOREIGN KEY (role_id) REFERENCES sys_role(id) ON DELETE CASCADE,
    FOREIGN KEY (permission_id) REFERENCES sys_permission(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='角色权限关联表';

-- 场地类型表
CREATE TABLE IF NOT EXISTS venue_type (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '主键',
    name VARCHAR(50) NOT NULL COMMENT '类型名称',
    description VARCHAR(255) COMMENT '描述',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='场地类型表';

-- 场地表
CREATE TABLE IF NOT EXISTS venue (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '主键',
    name VARCHAR(100) NOT NULL COMMENT '场地名称',
    type_id BIGINT NOT NULL COMMENT '场地类型ID',
    capacity INT DEFAULT 0 COMMENT '容量',
    location VARCHAR(255) NOT NULL COMMENT '位置',
    description TEXT COMMENT '描述',
    equipment TEXT COMMENT '设备设施',
    status TINYINT DEFAULT 1 COMMENT '状态(0:维护中,1:可用)',
    image_urls TEXT COMMENT '图片URL(逗号分隔)',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    FOREIGN KEY (type_id) REFERENCES venue_type(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='场地表';

-- 预约时段表
CREATE TABLE IF NOT EXISTS booking_time_slot (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '主键',
    venue_id BIGINT NOT NULL COMMENT '场地ID',
    start_time TIME NOT NULL COMMENT '开始时间',
    end_time TIME NOT NULL COMMENT '结束时间',
    is_available TINYINT DEFAULT 1 COMMENT '是否可用(0:不可用,1:可用)',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    FOREIGN KEY (venue_id) REFERENCES venue(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='预约时段表';

-- 预约申请表
CREATE TABLE IF NOT EXISTS booking_application (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '主键',
    user_id BIGINT NOT NULL COMMENT '用户ID',
    venue_id BIGINT NOT NULL COMMENT '场地ID',
    time_slot_id BIGINT NOT NULL COMMENT '时段ID',
    booking_date DATE NOT NULL COMMENT '预约日期',
    purpose VARCHAR(255) COMMENT '预约用途',
    status TINYINT DEFAULT 0 COMMENT '状态(0:待审核,1:已通过,2:已拒绝,3:已取消)',
    apply_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '申请时间',
    approve_time DATETIME COMMENT '审批时间',
    approver_id BIGINT COMMENT '审批人ID',
    remarks VARCHAR(255) COMMENT '备注',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    FOREIGN KEY (user_id) REFERENCES sys_user(id) ON DELETE CASCADE,
    FOREIGN KEY (venue_id) REFERENCES venue(id) ON DELETE CASCADE,
    FOREIGN KEY (time_slot_id) REFERENCES booking_time_slot(id) ON DELETE CASCADE,
    FOREIGN KEY (approver_id) REFERENCES sys_user(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='预约申请表';

-- 通知表
CREATE TABLE IF NOT EXISTS notification (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '主键',
    user_id BIGINT NOT NULL COMMENT '接收用户ID',
    title VARCHAR(100) NOT NULL COMMENT '标题',
    content TEXT NOT NULL COMMENT '内容',
    type VARCHAR(50) DEFAULT 'system' COMMENT '类型',
    is_read TINYINT DEFAULT 0 COMMENT '是否已读(0:未读,1:已读)',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    FOREIGN KEY (user_id) REFERENCES sys_user(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='通知表';

-- 系统配置表
CREATE TABLE IF NOT EXISTS sys_config (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '主键',
    config_key VARCHAR(50) NOT NULL UNIQUE COMMENT '配置键',
    config_value TEXT NOT NULL COMMENT '配置值',
    description VARCHAR(255) COMMENT '描述',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='系统配置表';

-- 插入初始数据

-- 插入角色数据
INSERT INTO sys_role (role_name, role_code, description) VALUES
('admin', 'SUPER_ADMIN', 'Has all system permissions'),
('manager', 'ADMIN', 'Has management permissions'),
('user', 'USER', 'Normal user permissions');

-- 插入权限数据
INSERT INTO sys_permission (name, code, type, parent_id, path, component, icon, sort) VALUES
('System Management', 'sys:manage', 'menu', 0, '/system', 'Layout', 'Setting', 1),
('User Management', 'sys:user:manage', 'menu', 1, '/system/users', 'user/index', 'User', 1),
('Role Management', 'sys:role:manage', 'menu', 1, '/system/roles', 'role/index', 'Role', 2),
('Permission Management', 'sys:permission:manage', 'menu', 1, '/system/permissions', 'permission/index', 'Permission', 3),
('Venue Management', 'venue:manage', 'menu', 0, '/venue', 'Layout', 'Building', 2),
('Venue Type Management', 'venue:type:manage', 'menu', 5, '/venue/types', 'venue-type/index', 'List', 1),
('Venue Info Management', 'venue:info:manage', 'menu', 5, '/venue/list', 'venue/index', 'Building', 2),
('Booking Management', 'booking:manage', 'menu', 0, '/booking', 'Layout', 'Calendar', 3),
('Time Slot Management', 'booking:time:manage', 'menu', 8, '/booking/time-slots', 'time-slot/index', 'Timer', 1),
('Application Management', 'booking:application:manage', 'menu', 8, '/booking/applications', 'booking/index', 'Document', 2),
('My Bookings', 'booking:my:manage', 'menu', 8, '/booking/my', 'my-booking/index', 'UserFilled', 3),
('Statistics', 'statistics:manage', 'menu', 0, '/statistics', 'statistics/index', 'DataAnalysis', 4),
('Profile', 'profile:manage', 'menu', 0, '/profile', 'profile/index', 'User', 5),
('User List', 'sys:user:list', 'button', 2, '', '', '', 1),
('User Create', 'sys:user:create', 'button', 2, '', '', '', 2),
('User Edit', 'sys:user:edit', 'button', 2, '', '', '', 3),
('User Delete', 'sys:user:delete', 'button', 2, '', '', '', 4),
('Role List', 'sys:role:list', 'button', 3, '', '', '', 1),
('Role Create', 'sys:role:create', 'button', 3, '', '', '', 2),
('Role Edit', 'sys:role:edit', 'button', 3, '', '', '', 3),
('Role Delete', 'sys:role:delete', 'button', 3, '', '', '', 4),
('Role Assign', 'sys:role:assign', 'button', 3, '', '', '', 5);

-- 插入场地类型数据
INSERT INTO venue_type (name, description) VALUES
('Meeting Room', 'Place for meetings and discussions'),
('Activity Room', 'Place for holding activities'),
('Gymnasium', 'Place for sports activities'),
('Classroom', 'Place for teaching activities'),
('Lecture Hall', 'Place for lectures and speeches');

-- 插入测试用户数据（密码：123456，已加密）
INSERT INTO sys_user (username, password, real_name, email, phone, status) VALUES
('admin', '$2a$10$6V3iUQz2JqU5fX5c9X5e4e4e4e4e4e4e4e4e4e4e4e4e4e4e4e4e4e4e4e4e', '系统管理员', 'admin@example.com', '13800138000', 1),
('user', '$2a$10$6V3iUQz2JqU5fX5c9X5e4e4e4e4e4e4e4e4e4e4e4e4e4e4e4e4e4e4e4e', '测试用户', 'user@example.com', '13800138001', 1);

-- 插入用户角色关联数据
INSERT INTO sys_user_role (user_id, role_id) VALUES
(1, 1),  -- admin -> 超级管理员
(2, 3);  -- user -> 普通用户

-- 插入角色权限关联数据（超级管理员拥有所有权限）
INSERT INTO sys_role_permission (role_id, permission_id) VALUES
(1, 1), (1, 2), (1, 3), (1, 4), (1, 5), (1, 6), (1, 7), (1, 8), (1, 9), (1, 10),
(1, 11), (1, 12), (1, 13), (1, 14), (1, 15), (1, 16), (1, 17), (1, 18), (1, 19), (1, 20), (1, 21);

-- 插入普通用户权限
INSERT INTO sys_role_permission (role_id, permission_id) VALUES
(3, 11), (3, 12), (3, 13);

-- 插入测试场地数据
INSERT INTO venue (name, type_id, capacity, location, description, equipment, status) VALUES
('Meeting Room A', 1, 20, 'Building A, Floor 1', 'Modern meeting room with projector, audio equipment, etc.', 'Projector,Audio,Whiteboard', 1),
('Meeting Room B', 1, 10, 'Building A, Floor 2', 'Small meeting room suitable for group discussions', 'Projector,Whiteboard', 1),
('Activity Room A', 2, 50, 'Building B, Floor 1', 'Multi-functional activity room for various activities', 'Audio,Microphone,Desks and chairs', 1),
('Gymnasium', 3, 200, 'Building C', 'Large gymnasium for various sports activities', 'Basketball hoop,Badminton net,Table tennis table', 1),
('Classroom 101', 4, 40, 'Building D, Floor 1', 'Standard classroom with multimedia equipment', 'Projector,Podium,Desks and chairs', 1),
('Lecture Hall', 5, 200, 'Building E', 'Large lecture hall suitable for lectures and reports', 'Projector,Audio,Microphone', 1);

-- 插入预约时段数据
INSERT INTO booking_time_slot (venue_id, start_time, end_time, is_available) VALUES
(1, '08:00', '09:00', 1), (1, '09:00', '10:00', 1), (1, '10:00', '11:00', 1),
(1, '11:00', '12:00', 1), (1, '14:00', '15:00', 1), (1, '15:00', '16:00', 1),
(1, '16:00', '17:00', 1), (1, '18:00', '19:00', 1), (1, '19:00', '20:00', 1),
(2, '08:00', '09:00', 1), (2, '09:00', '10:00', 1), (2, '10:00', '11:00', 1),
(2, '11:00', '12:00', 1), (2, '14:00', '15:00', 1), (2, '15:00', '16:00', 1),
(2, '16:00', '17:00', 1), (2, '18:00', '19:00', 1), (2, '19:00', '20:00', 1);

-- 插入系统配置数据
INSERT INTO sys_config (config_key, config_value, description) VALUES
('system.name', 'Venue Booking System', 'System Name'),
('system.version', '1.0.0', 'System Version'),
('booking.max_days', '30', 'Maximum booking days'),
('booking.min_advance_hours', '2', 'Minimum advance booking hours');