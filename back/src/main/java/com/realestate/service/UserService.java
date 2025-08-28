package com.realestate.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.realestate.entity.User;
import com.realestate.vo.LoginRequest;
import com.realestate.vo.LoginResponse;

/**
 * 用户服务接口
 *
 * @author System
 */
public interface UserService extends IService<User> {
    
    /**
     * 用户登录
     *
     * @param loginRequest 登录请求
     * @return 登录响应
     */
    LoginResponse login(LoginRequest loginRequest);
    
    /**
     * 根据用户名查找用户
     *
     * @param username 用户名
     * @return 用户信息
     */
    User findByUsername(String username);
}