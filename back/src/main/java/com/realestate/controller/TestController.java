package com.realestate.controller;

import com.realestate.vo.Result;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.Map;

/**
 * 测试控制器 - 用于验证BCrypt功能
 */
@RestController
@RequestMapping("/test")
@CrossOrigin(origins = "*")
public class TestController {

    @Autowired
    private PasswordEncoder passwordEncoder;

    /**
     * 测试BCrypt编码和验证
     */
    @GetMapping("/bcrypt")
    public Result<Map<String, Object>> testBCrypt(@RequestParam(defaultValue = "admin123") String password) {
        Map<String, Object> result = new HashMap<>();
        
        // 生成哈希
        String hash = passwordEncoder.encode(password);
        result.put("原始密码", password);
        result.put("生成的哈希", hash);
        
        // 验证哈希
        boolean matches = passwordEncoder.matches(password, hash);
        result.put("验证结果", matches);
        
        // 测试已知的哈希值
        String[] knownHashes = {
            "$2a$10$N9qo8uLOickgx2ZMRZoMye3FQ.40LzFJwF8BLT4lXUqOYPNrOG.Qa", // admin123
            "$2a$10$mGj4mJVj8gP8T8rJ5m0tPeMdWJZVLWZCjF8HBTmJDK3MJL6Zr5bK2", // admin123
            "$2a$10$CwTycUXWue0Thq9StjUM0uK/6B3S2cOUOWbuwE/hCYiCWHhC7aLya"  // 123456
        };
        
        Map<String, Boolean> hashTests = new HashMap<>();
        for (int i = 0; i < knownHashes.length; i++) {
            hashTests.put("哈希" + (i+1) + " (admin123)", passwordEncoder.matches("admin123", knownHashes[i]));
            hashTests.put("哈希" + (i+1) + " (123456)", passwordEncoder.matches("123456", knownHashes[i]));
        }
        result.put("已知哈希测试", hashTests);
        
        return Result.success(result);
    }
}
