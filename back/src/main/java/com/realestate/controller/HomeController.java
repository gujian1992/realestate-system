package com.realestate.controller;

import com.realestate.vo.Result;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.Map;

/**
 * 首页控制器
 *
 * @author System
 */
@RestController
@RequestMapping("/home")
@CrossOrigin(origins = "*")
public class HomeController {

    /**
     * 获取首页统计数据
     */
    @GetMapping("/statistics")
    public Result<Map<String, Object>> getStatistics() {
        Map<String, Object> data = new HashMap<>();
        
        // 检索模块数据
        Map<String, Object> searchData = new HashMap<>();
        searchData.put("totalProperties", 15847);
        searchData.put("monthlyGrowth", 5.2);
        searchData.put("trendData", new int[]{120, 132, 101, 134, 90, 230, 210});
        
        // 筛选模块数据
        Map<String, Object> filterData = new HashMap<>();
        filterData.put("activeFilters", 8);
        filterData.put("percentage", 5);
        filterData.put("categories", new String[]{"住宅", "商业", "工业", "其他"});
        filterData.put("categoryValues", new int[]{45, 25, 20, 10});
        
        // 分析模块数据
        Map<String, Object> analysisData = new HashMap<>();
        analysisData.put("totalReports", 156);
        analysisData.put("monthlyReports", 23);
        analysisData.put("percentage", 5);
        analysisData.put("reportData", new int[]{89, 90, 94, 108, 115, 125, 140});
        
        data.put("search", searchData);
        data.put("filter", filterData);
        data.put("analysis", analysisData);
        
        return Result.success(data);
    }

    /**
     * 获取系统信息
     */
    @GetMapping("/info")
    public Result<Map<String, Object>> getSystemInfo() {
        Map<String, Object> info = new HashMap<>();
        info.put("systemName", "房地产市场景气度分析系统");
        info.put("version", "1.0.0");
        info.put("description", "STAY AHEAD IN INVESTMENT");
        info.put("lastUpdateTime", "2024-01-15 10:30:00");
        
        return Result.success(info);
    }
}