package com.realestate.util;

import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;

/**
 * BCrypt测试工具
 * 用于生成和验证BCrypt哈希值
 */
public class BCryptTestUtil {
    
    public static void main(String[] args) {
        BCryptPasswordEncoder encoder = new BCryptPasswordEncoder();
        
        // 生成admin123的哈希值
        String adminPassword = "admin123";
        String adminHash = encoder.encode(adminPassword);
        System.out.println("admin123的BCrypt哈希值:");
        System.out.println(adminHash);
        System.out.println("验证: " + encoder.matches(adminPassword, adminHash));
        System.out.println();
        
        // 生成user123的哈希值
        String userPassword = "user123";
        String userHash = encoder.encode(userPassword);
        System.out.println("user123的BCrypt哈希值:");
        System.out.println(userHash);
        System.out.println("验证: " + encoder.matches(userPassword, userHash));
        System.out.println();
        
        // 生成SQL插入语句
        System.out.println("=== SQL插入语句 ===");
        System.out.println("DELETE FROM `sys_user` WHERE `username` IN ('admin', 'testuser');");
        System.out.println();
        System.out.println("INSERT INTO `sys_user` (`username`, `password`, `email`, `real_name`, `status`, `role`) VALUES");
        System.out.println("('" + "admin" + "', '" + adminHash + "', 'admin@realestate.com', '系统管理员', 1, 'admin'),");
        System.out.println("('" + "testuser" + "', '" + userHash + "', 'user@realestate.com', '测试用户', 1, 'user');");
    }
}
