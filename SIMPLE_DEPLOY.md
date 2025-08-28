# 🚀 简化版Linux Docker部署指南

## 📋 快速部署步骤

### 1. 安装Docker环境

**Ubuntu系统:**
```bash
# 一键安装Docker
curl -fsSL https://get.docker.com -o get-docker.sh
sudo sh get-docker.sh

# 安装Docker Compose
sudo curl -L "https://github.com/docker/compose/releases/download/v2.20.0/docker-compose-$(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose
sudo chmod +x /usr/local/bin/docker-compose

# 启动Docker
sudo systemctl start docker
sudo systemctl enable docker
sudo usermod -aG docker $USER
```

### 2. 上传项目代码

```bash
# 方法1: Git克隆
git clone <your-repo-url> realestate-system
cd realestate-system

# 方法2: 文件上传
scp -r ./project user@server:/home/user/realestate-system
ssh user@server
cd realestate-system
```

### 3. 一键部署

```bash
# 给脚本执行权限
chmod +x deploy.sh

# 执行部署
./deploy.sh
```

### 4. 验证部署

```bash
# 检查服务状态
docker-compose ps

# 查看日志
docker-compose logs -f

# 测试访问
curl http://localhost/api/home/info
```

## 🔧 配置说明

### 默认配置
- **前端**: http://localhost (80端口)
- **后端**: http://localhost/api (8080端口)
- **数据库**: localhost:3306

### Docker环境数据库配置
```yaml
数据库名: realestate_analysis
用户名: realestate
密码: realestate123
Root密码: realestate123456
```

### 应用默认账号
```
管理员: admin / admin123
用户: testuser / user123
```

## 🎯 配置优势

### ✅ 本地开发
- `application.yml`保持原有配置
- 使用localhost:3306连接本地MySQL
- 默认用户名root，密码123456

### ✅ Docker部署  
- 自动使用容器名mysql:3306
- 使用Docker环境的数据库配置
- 环境变量自动覆盖默认值

### ✅ 无需.env文件
- 所有配置直接写在docker-compose.yml中
- 简化部署流程
- 减少配置文件管理

## 🛠️ 常用命令

```bash
# 启动服务
docker-compose up -d

# 停止服务
docker-compose down

# 重启服务
docker-compose restart

# 查看日志
docker-compose logs -f [service-name]

# 进入容器
docker-compose exec backend bash
docker-compose exec mysql mysql -u root -p

# 重新构建
docker-compose up -d --build
```

## 🔒 生产环境安全

如果是生产环境，建议修改docker-compose.yml中的密码：

```yaml
environment:
  MYSQL_ROOT_PASSWORD: YourSecurePassword123!
  MYSQL_PASSWORD: YourSecurePassword123!
  JWT_SECRET: YourSecureJWTKey2024WithEnoughLength
```

## 🚨 故障排除

### 端口冲突
```bash
# 查看端口占用
sudo netstat -tlnp | grep :80
sudo lsof -i :80

# 停止冲突服务
sudo systemctl stop apache2
sudo systemctl stop nginx
```

### 重新部署
```bash
# 完全清理重建
docker-compose down --rmi all -v
docker-compose up -d --build
```

---

**🎉 部署完成后访问: http://your-server-ip**