-- 创建数据库
CREATE DATABASE IF NOT EXISTS `realestate_analysis` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE `realestate_analysis`;

-- 创建用户表
CREATE TABLE `sys_user` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `username` varchar(50) NOT NULL COMMENT '用户名',
  `password` varchar(100) NOT NULL COMMENT '密码',
  `email` varchar(100) DEFAULT NULL COMMENT '邮箱',
  `phone` varchar(20) DEFAULT NULL COMMENT '手机号',
  `real_name` varchar(50) DEFAULT NULL COMMENT '真实姓名',
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '用户状态：0-禁用，1-启用',
  `role` varchar(20) NOT NULL DEFAULT 'user' COMMENT '用户角色：admin-管理员，user-普通用户',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` tinyint(1) NOT NULL DEFAULT '0' COMMENT '逻辑删除：0-未删除，1-已删除',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_username` (`username`),
  KEY `idx_status` (`status`),
  KEY `idx_role` (`role`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户表';

-- 插入默认管理员用户 (密码: admin123)
INSERT INTO `sys_user` (`username`, `password`, `email`, `real_name`, `status`, `role`) VALUES 
('admin', '$2a$10$6/xdecxJXgcOHOIg7iZbr.tS3HY6Z7sKUi8R7OmUqKCWvlk1G9jJa', 'admin@realestate.com', '系统管理员', 1, 'admin');

-- 插入测试用户 (密码: user123)
INSERT INTO `sys_user` (`username`, `password`, `email`, `real_name`, `status`, `role`) VALUES 
('testuser', '$2a$10$p.eG3V8zX8M8HyK8aTF4KOuPz4KXGZXh7N6m1L2V8gKXH5nM2L9Z6', 'user@realestate.com', '测试用户', 1, 'user');