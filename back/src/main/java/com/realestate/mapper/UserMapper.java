package com.realestate.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.realestate.entity.User;
import org.apache.ibatis.annotations.Mapper;

/**
 * 用户数据访问层
 *
 * @author System
 */
@Mapper
public interface UserMapper extends BaseMapper<User> {
}