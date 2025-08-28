package com.realestate.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.realestate.entity.User;
import com.realestate.mapper.UserMapper;
import com.realestate.service.UserService;
import com.realestate.util.JwtUtil;
import com.realestate.vo.LoginRequest;
import com.realestate.vo.LoginResponse;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

/**
 * 用户服务实现类
 *
 * @author System
 */
@Service
public class UserServiceImpl extends ServiceImpl<UserMapper, User> implements UserService {

    @Autowired
    private PasswordEncoder passwordEncoder;

    @Autowired
    private JwtUtil jwtUtil;

    @Override
    public LoginResponse login(LoginRequest loginRequest) {
        // 调试：生成当前密码的正确哈希值
        String currentPasswordHash = passwordEncoder.encode(loginRequest.getPassword());
        System.out.println("=== BCrypt调试信息 ===");
        System.out.println("输入密码: " + loginRequest.getPassword());
        System.out.println("当前生成的哈希: " + currentPasswordHash);
        System.out.println("验证当前生成的哈希: " + passwordEncoder.matches(loginRequest.getPassword(), currentPasswordHash));
        
        // 根据用户名查找用户
        User user = findByUsername(loginRequest.getUsername());
        
        if (user == null) {
            throw new RuntimeException("用户不存在");
        }
        
        if (user.getStatus() == 0) {
            throw new RuntimeException("用户已被禁用");
        }
        
        // 验证密码
        System.out.println("数据库哈希: " + user.getPassword());
        boolean passwordMatch = passwordEncoder.matches(loginRequest.getPassword(), user.getPassword());
        System.out.println("密码验证结果: " + passwordMatch);
        
        // 如果验证失败，尝试使用当前生成的哈希更新数据库
        if (!passwordMatch) {
            System.out.println("密码验证失败，建议更新数据库为: " + currentPasswordHash);
            throw new RuntimeException("密码错误");
        }
        
        // 生成token
        String token = jwtUtil.generateToken(user.getUsername());
        
        // 构建响应
        LoginResponse response = new LoginResponse();
        response.setToken(token);
        response.setUsername(user.getUsername());
        response.setRealName(user.getRealName());
        response.setRole(user.getRole());
        
        return response;
    }

    @Override
    public User findByUsername(String username) {
        LambdaQueryWrapper<User> queryWrapper = new LambdaQueryWrapper<>();
        queryWrapper.eq(User::getUsername, username);
        return this.getOne(queryWrapper);
    }
}