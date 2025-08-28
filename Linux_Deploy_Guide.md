# Linux服务器Docker部署指南

## 🚀 快速部署步骤

### 1. 服务器环境准备

**最低配置要求:**
- Linux系统 (Ubuntu 18.04+/CentOS 7+)
- 2GB+ 内存，4GB推荐
- 10GB+ 可用磁盘空间

### 2. 安装Docker环境

**Ubuntu系统:**
```bash
# 更新系统
sudo apt update

# 安装Docker
curl -fsSL https://get.docker.com -o get-docker.sh
sudo sh get-docker.sh

# 安装Docker Compose
sudo curl -L "https://github.com/docker/compose/releases/download/v2.20.0/docker-compose-$(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose
sudo chmod +x /usr/local/bin/docker-compose

# 启动Docker服务
sudo systemctl start docker
sudo systemctl enable docker

# 添加用户到docker组
sudo usermod -aG docker $USER
```

**CentOS系统:**
```bash
# 安装Docker
sudo yum install -y yum-utils
sudo yum-config-manager --add-repo https://download.docker.com/linux/centos/docker-ce.repo
sudo yum install -y docker-ce docker-ce-cli containerd.io

# 安装Docker Compose
sudo curl -L "https://github.com/docker/compose/releases/download/v2.20.0/docker-compose-$(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose
sudo chmod +x /usr/local/bin/docker-compose

# 启动服务
sudo systemctl start docker
sudo systemctl enable docker
sudo usermod -aG docker $USER
```

### 3. 上传项目代码

**方法1: Git克隆**
```bash
git clone <your-repo-url> realestate-system
cd realestate-system
```

**方法2: 文件上传**
```bash
# 本地打包
tar -czf realestate.tar.gz .

# 上传到服务器
scp realestate.tar.gz user@server-ip:/home/user/

# 服务器解压
tar -xzf realestate.tar.gz
```

### 4. 一键部署

```bash
# 给部署脚本执行权限
chmod +x deploy.sh

# 执行部署
./deploy.sh
```

### 5. 验证部署

```bash
# 检查服务状态
docker-compose ps

# 查看日志
docker-compose logs -f

# 测试访问
curl http://localhost/api/home/info
```

## 🔧 配置说明

### 端口映射
- 前端: 80端口
- 后端API: 8080端口  
- MySQL: 3306端口

### 默认账号
- 管理员: admin / admin123
- 用户: testuser / user123

## 🛠️ 常用命令

```bash
# 启动服务
docker-compose up -d

# 停止服务  
docker-compose down

# 重启服务
docker-compose restart

# 查看日志
docker-compose logs [service-name]

# 进入容器
docker-compose exec [service-name] bash
```

## 🔒 生产环境安全

### 防火墙配置
```bash
# 开放必要端口
sudo ufw allow 80/tcp
sudo ufw allow 443/tcp
sudo ufw enable
```

### 修改默认密码
编辑 `docker-compose.yml` 中的数据库密码：
```yaml
environment:
  MYSQL_ROOT_PASSWORD: your_secure_password
  MYSQL_PASSWORD: your_secure_password
```

## 📊 监控维护

### 查看资源使用
```bash
# 容器资源使用
docker stats

# 磁盘使用
df -h
docker system df
```

### 数据备份
```bash
# 备份数据库
docker-compose exec mysql mysqldump -u root -p realestate_analysis > backup.sql

# 备份数据卷
docker run --rm -v realestate-system_mysql_data:/data -v $(pwd):/backup alpine tar czf /backup/mysql_backup.tar.gz /data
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

### 内存不足
```bash
# 清理Docker缓存
docker system prune -a -f

# 查看内存使用
free -h
```

### 重新部署
```bash
# 完全清理重建
docker-compose down --rmi all -v
docker-compose up -d --build
```

部署完成后访问: **http://your-server-ip** 🎉