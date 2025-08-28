package com.realestate;

import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

/**
 * 房地产市场景气度分析系统启动类
 * 
 * @author System
 */
@SpringBootApplication
@MapperScan("com.realestate.mapper")
public class RealEstateApplication {

    public static void main(String[] args) {
        SpringApplication.run(RealEstateApplication.class, args);
        System.out.println("===========================================");
        System.out.println("房地产市场景气度分析系统启动成功!");
        System.out.println("访问地址: http://localhost:8080");
        System.out.println("===========================================");
    }
}