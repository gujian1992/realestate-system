# 房地产市场景气度分析系统

一个基于 Spring Boot + Vue 3 的房地产市场数据分析平台，提供专业的市场景气度分析服务。

## 🏗️ 技术栈

### 后端
- **Spring Boot 2.7.18** - 企业级Java框架
- **MySQL 8.0** - 关系型数据库
- **MyBatis-Plus 3.5.3** - 持久层框架
- **Spring Security** - 安全框架
- **JWT** - 无状态身份认证
- **Maven** - 项目管理工具
- **Java 1.8** - 编程语言

### 前端
- **Vue 3** - 渐进式JavaScript框架
- **Vite** - 现代化构建工具
- **Element Plus** - Vue 3 UI组件库
- **ECharts** - 数据可视化图表库
- **Pinia** - 状态管理
- **Vue Router** - 路由管理
- **Axios** - HTTP客户端

## 🎨 设计特色

- **深蓝色科技风格** - 专业、现代的视觉设计
- **响应式布局** - 适配各种设备尺寸
- **数据可视化** - 丰富的图表展示
- **科技感动效** - 流畅的交互体验

## 📁 项目结构

```
project/
├── src/main/java/com/realestate/          # 后端源码
│   ├── RealEstateApplication.java         # 启动类
│   ├── config/                            # 配置类
│   │   ├── SecurityConfig.java           # 安全配置
│   │   └── MybatisPlusConfig.java        # MyBatis配置
│   ├── controller/                        # 控制层
│   │   ├── AuthController.java           # 认证控制器
│   │   └── HomeController.java           # 首页控制器
│   ├── service/                           # 服务层
│   │   ├── UserService.java              # 用户服务接口
│   │   └── impl/                         # 服务实现
│   ├── entity/                            # 实体类
│   │   └── User.java                     # 用户实体
│   ├── mapper/                            # 数据访问层
│   │   └── UserMapper.java               # 用户Mapper
│   ├── vo/                                # 视图对象
│   │   ├── LoginRequest.java             # 登录请求
│   │   ├── LoginResponse.java            # 登录响应
│   │   └── Result.java                   # 统一响应
│   └── util/                              # 工具类
│       └── JwtUtil.java                  # JWT工具
├── src/main/resources/
│   ├── application.yml                    # 应用配置
│   └── db/migration/                      # 数据库脚本
│       └── V1__Create_User_Table.sql     # 用户表脚本
├── frontend/                              # 前端源码
│   ├── src/
│   │   ├── views/                        # 页面组件
│   │   │   ├── Login.vue                 # 登录页面
│   │   │   ├── Home.vue                  # 首页
│   │   │   ├── DataSearch.vue            # 数据检索
│   │   │   ├── Analysis.vue              # 分析页面
│   │   │   └── Management.vue            # 管理页面
│   │   ├── layout/                       # 布局组件
│   │   │   └── Layout.vue                # 主布局
│   │   ├── stores/                       # 状态管理
│   │   │   └── auth.js                   # 认证状态
│   │   ├── api/                          # API接口
│   │   │   ├── request.js                # 请求拦截
│   │   │   ├── auth.js                   # 认证API
│   │   │   └── home.js                   # 首页API
│   │   ├── router/                       # 路由配置
│   │   │   └── index.js                  # 路由定义
│   │   └── styles/                       # 样式文件
│   │       └── global.css                # 全局样式
│   ├── index.html                        # HTML模板
│   ├── package.json                      # 依赖配置
│   └── vite.config.js                    # Vite配置
└── pom.xml                               # Maven配置
```

## 🚀 快速开始

### 🐳 Docker部署（推荐）

#### 从GitHub直接部署
```bash
# 克隆项目
git clone https://github.com/your-username/realestate-system.git
cd realestate-system

# 一键部署
chmod +x deploy.sh
./deploy.sh
```

#### 环境要求
- **Docker 20.10+**
- **Docker Compose 1.29+**
- **2GB+ 内存**

### 💻 本地开发环境

#### 环境要求
- **Java 1.8+**
- **Node.js 16+**
- **MySQL 8.0+**
- **Maven 3.6+**

### 1. 数据库设置

```sql
-- 创建数据库
CREATE DATABASE realestate_analysis CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- 执行初始化脚本
-- 运行 src/main/resources/db/migration/V1__Create_User_Table.sql
```

### 2. 后端启动

```bash
# 克隆项目（如果需要）
git clone <repository-url>
cd project

# 配置数据库连接
# 编辑 src/main/resources/application.yml 中的数据库配置

# 编译并启动
mvn clean package
mvn spring-boot:run

# 或者使用IDE直接运行 RealEstateApplication.java
```

后端服务将在 http://localhost:8080 启动

### 3. 前端启动

```bash
# 进入前端目录
cd frontend

# 安装依赖
npm install

# 启动开发服务器
npm run dev
```

前端应用将在 http://localhost:3000 启动

## 👤 默认账号

系统预置了以下测试账号：

| 角色 | 用户名 | 密码 | 说明 |
|------|--------|------|------|
| 管理员 | admin | admin123 | 系统管理员账号 |
| 普通用户 | testuser | user123 | 测试用户账号 |

## 🔧 主要功能

### 已完成功能

- ✅ **用户认证系统** - JWT无状态登录
- ✅ **响应式登录页面** - 科技风格UI设计
- ✅ **主导航布局** - 顶部导航栏设计
- ✅ **首页dashboard** - 数据可视化展示
- ✅ **路由守卫** - 基于角色的访问控制

### 开发中功能

- 🚧 **数据检索模块** - 房地产数据查询功能
- 🚧 **数据分析模块** - 市场景气度分析算法
- 🚧 **系统管理模块** - 用户和权限管理

## 🎯 系统特色

### 技术亮点

1. **前后端分离架构** - RESTful API设计
2. **MyBatis-Plus集成** - 简化数据库操作
3. **JWT身份认证** - 无状态安全认证
4. **响应式设计** - 适配多设备访问
5. **模块化开发** - 清晰的代码组织结构

### UI设计特色

1. **深蓝科技风格** - 专业的视觉设计
2. **动态背景效果** - 科技感线条动画
3. **数据可视化** - ECharts图表展示
4. **交互动效** - 流畅的用户体验

## 📊 API接口

### 认证接口

```
POST /api/auth/login    # 用户登录
POST /api/auth/logout   # 用户登出
```

### 首页接口

```
GET /api/home/statistics # 获取统计数据
GET /api/home/info      # 获取系统信息
```

## 🔐 安全配置

- Spring Security 安全框架
- JWT Token 认证
- CORS 跨域配置
- 密码加密存储
- 角色权限控制

## 📝 开发规范

### 后端规范

- 统一响应格式 (`Result<T>`)
- RESTful API设计
- 异常统一处理
- 数据库字段命名规范

### 前端规范

- Vue 3 Composition API
- 组件化开发
- 统一状态管理
- CSS变量主题化

## 🤝 贡献指南

1. Fork 项目
2. 创建特性分支 (`git checkout -b feature/AmazingFeature`)
3. 提交更改 (`git commit -m 'Add some AmazingFeature'`)
4. 推送到分支 (`git push origin feature/AmazingFeature`)
5. 创建 Pull Request

## 📄 许可证

本项目采用 MIT 许可证 - 查看 [LICENSE](LICENSE) 文件了解详情

## 📞 支持与反馈

如有问题或建议，请联系开发团队或提交 Issue。

---

## 📦 部署方式

### 🐳 Docker部署
- [简化部署指南](SIMPLE_DEPLOY.md)
- [CentOS部署指南](CENTOS_DEPLOY.md)
- [生产环境部署](DEPLOYMENT_CHECKLIST.md)

### 🔧 GitHub部署
- [GitHub部署说明](GITHUB_DEPLOY.md)
- 支持自动化CI/CD部署

## 🤝 贡献指南

1. Fork 本项目
2. 创建特性分支 (`git checkout -b feature/AmazingFeature`)
3. 提交更改 (`git commit -m 'Add some AmazingFeature'`)
4. 推送到分支 (`git push origin feature/AmazingFeature`)
5. 创建 Pull Request

## 📄 许可证

本项目采用 MIT 许可证 - 查看 [LICENSE](LICENSE) 文件了解详情

## 📞 支持与反馈

- 🐛 [报告Bug](https://github.com/your-username/realestate-system/issues)
- 💡 [功能建议](https://github.com/your-username/realestate-system/issues)
- 📧 技术支持: your-email@example.com

---

**房地产市场景气度分析系统** - STAY AHEAD IN INVESTMENT 🏠📈

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Docker](https://img.shields.io/badge/Docker-Ready-blue.svg)](https://www.docker.com/)
[![Spring Boot](https://img.shields.io/badge/Spring%20Boot-2.7.18-green.svg)](https://spring.io/projects/spring-boot)
[![Vue.js](https://img.shields.io/badge/Vue.js-3.x-green.svg)](https://vuejs.org/)