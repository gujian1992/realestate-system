# 🚀 CentOS系统Docker部署指南

## 📋 CentOS部署步骤

### 步骤1: 安装Docker环境

#### 1.1 更新系统
```bash
# 更新系统包
sudo yum update -y

# 安装必要工具
sudo yum install -y yum-utils device-mapper-persistent-data lvm2 curl wget git
```

#### 1.2 安装Docker
```bash
# 添加Docker官方仓库
sudo yum-config-manager --add-repo https://download.docker.com/linux/centos/docker-ce.repo

# 安装Docker
sudo yum install -y docker-ce docker-ce-cli containerd.io

# 启动Docker服务
sudo systemctl start docker
sudo systemctl enable docker

# 验证Docker安装
sudo docker --version
sudo docker run hello-world
```

#### 1.3 安装Docker Compose
```bash
# 下载Docker Compose
sudo curl -L "https://github.com/docker/compose/releases/download/v2.20.0/docker-compose-$(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose

# 添加执行权限
sudo chmod +x /usr/local/bin/docker-compose

# 创建软链接（可选）
sudo ln -s /usr/local/bin/docker-compose /usr/bin/docker-compose

# 验证安装
docker-compose --version
```

#### 1.4 配置用户权限
```bash
# 将当前用户添加到docker组
sudo usermod -aG docker $USER

# 重新登录或执行以下命令使权限生效
newgrp docker

# 测试权限
docker ps
```

### 步骤2: 配置防火墙

#### 2.1 配置firewalld
```bash
# 检查防火墙状态
sudo systemctl status firewalld

# 开放必要端口
sudo firewall-cmd --permanent --add-port=80/tcp    # 前端
sudo firewall-cmd --permanent --add-port=8080/tcp  # 后端API
sudo firewall-cmd --permanent --add-port=3306/tcp  # MySQL（可选，仅内网访问建议不开放）

# 重载防火墙配置
sudo firewall-cmd --reload

# 查看开放的端口
sudo firewall-cmd --list-ports
```

#### 2.2 或者关闭防火墙（不推荐生产环境）
```bash
# 临时关闭防火墙
sudo systemctl stop firewalld
sudo systemctl disable firewalld
```

### 步骤3: 上传项目代码

#### 方法1: 使用Git（推荐）
```bash
# 克隆项目
git clone <your-repository-url> realestate-system
cd realestate-system

# 如果是私有仓库，需要配置SSH密钥或使用HTTPS认证
```

#### 方法2: 使用scp上传
```bash
# 在本地打包项目
tar -czf realestate-system.tar.gz .

# 上传到CentOS服务器
scp realestate-system.tar.gz user@your-server-ip:/home/user/

# 在服务器上解压
ssh user@your-server-ip
cd /home/user
tar -xzf realestate-system.tar.gz
cd realestate-system
```

#### 方法3: 使用FTP工具
- 使用WinSCP、FileZilla等工具上传项目文件夹

### 步骤4: 执行部署

#### 4.1 检查项目文件
```bash
# 确认项目结构
ls -la
# 应该看到：back/ frontend/ docker-compose.yml deploy.sh 等文件
```

#### 4.2 给脚本执行权限
```bash
chmod +x deploy.sh
```

#### 4.3 执行部署
```bash
# 运行部署脚本
./deploy.sh

# 或者手动执行
docker-compose up -d --build
```

### 步骤5: 验证部署

#### 5.1 检查容器状态
```bash
# 查看运行中的容器
docker-compose ps

# 查看所有容器
docker ps -a

# 应该看到3个容器：mysql, backend, frontend
```

#### 5.2 查看日志
```bash
# 查看所有服务日志
docker-compose logs

# 查看特定服务日志
docker-compose logs -f mysql
docker-compose logs -f backend
docker-compose logs -f frontend
```

#### 5.3 测试访问
```bash
# 测试后端API
curl http://localhost:8080/api/home/info

# 测试前端（在浏览器中访问）
# http://your-server-ip
```

### 步骤6: 配置域名访问（可选）

#### 6.1 配置Nginx反向代理（如果需要）
```bash
# 安装Nginx
sudo yum install -y nginx

# 配置Nginx
sudo nano /etc/nginx/conf.d/realestate.conf
```

添加以下配置：
```nginx
server {
    listen 80;
    server_name your-domain.com;
    
    location / {
        proxy_pass http://localhost:80;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
    }
    
    location /api/ {
        proxy_pass http://localhost:8080/api/;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
    }
}
```

```bash
# 启动Nginx
sudo systemctl start nginx
sudo systemctl enable nginx
```

## 🔧 CentOS特有配置

### SELinux配置
```bash
# 检查SELinux状态
getenforce

# 如果是Enforcing，可能需要配置SELinux策略或临时关闭
sudo setenforce 0

# 永久关闭SELinux（重启后生效）
sudo sed -i 's/SELINUX=enforcing/SELINUX=disabled/' /etc/selinux/config
```

### 系统资源优化
```bash
# 查看系统资源
free -h
df -h

# 如果内存不足，可以添加swap
sudo fallocate -l 2G /swapfile
sudo chmod 600 /swapfile
sudo mkswap /swapfile
sudo swapon /swapfile

# 永久启用swap
echo '/swapfile none swap sw 0 0' | sudo tee -a /etc/fstab
```

## 📊 部署后配置

### 默认访问信息
- **前端地址**: http://your-server-ip
- **后端API**: http://your-server-ip/api
- **数据库**: localhost:3306

### 默认账号信息
```
应用登录账号:
- 管理员: admin / admin123
- 用户: testuser / user123

Docker数据库配置:
- 数据库: realestate_analysis
- 用户名: realestate
- 密码: realestate123
- Root密码: realestate123456
```

## 🛠️ 常用管理命令

### Docker服务管理
```bash
# 启动服务
docker-compose up -d

# 停止服务
docker-compose down

# 重启服务
docker-compose restart

# 查看状态
docker-compose ps

# 查看日志
docker-compose logs -f

# 进入容器
docker-compose exec backend bash
docker-compose exec mysql mysql -u root -p
```

### 系统服务管理
```bash
# Docker服务
sudo systemctl start docker
sudo systemctl stop docker
sudo systemctl restart docker
sudo systemctl status docker

# 防火墙服务
sudo systemctl start firewalld
sudo systemctl stop firewalld
sudo systemctl status firewalld
```

## 🚨 故障排除

### 常见问题

#### 1. Docker启动失败
```bash
# 检查Docker服务状态
sudo systemctl status docker

# 查看Docker日志
sudo journalctl -u docker

# 重启Docker服务
sudo systemctl restart docker
```

#### 2. 端口被占用
```bash
# 查看端口占用
sudo netstat -tlnp | grep :80
sudo ss -tlnp | grep :80

# 停止占用端口的服务
sudo systemctl stop httpd  # Apache
sudo systemctl stop nginx  # Nginx
```

#### 3. 防火墙阻止访问
```bash
# 检查防火墙规则
sudo firewall-cmd --list-all

# 临时开放端口
sudo firewall-cmd --add-port=80/tcp
sudo firewall-cmd --add-port=8080/tcp

# 永久开放端口
sudo firewall-cmd --permanent --add-port=80/tcp
sudo firewall-cmd --reload
```

#### 4. 内存不足
```bash
# 查看内存使用
free -h

# 清理Docker缓存
docker system prune -f

# 添加swap空间（如上面步骤）
```

#### 5. 权限问题
```bash
# 确保用户在docker组中
groups $USER

# 重新添加用户到docker组
sudo usermod -aG docker $USER
newgrp docker
```

## 📈 性能监控

### 系统监控
```bash
# 查看系统资源
top
htop  # 需要安装: sudo yum install -y htop

# 查看磁盘使用
df -h
du -sh /var/lib/docker

# 查看Docker资源使用
docker stats
```

### 日志管理
```bash
# 查看系统日志
sudo journalctl -f

# 查看Docker日志
sudo journalctl -u docker -f

# 清理Docker日志
docker system prune -f
```

---

## ✅ 部署完成检查清单

- [ ] Docker和Docker Compose安装成功
- [ ] 防火墙配置正确
- [ ] 项目代码上传完成
- [ ] 容器启动成功
- [ ] 前端页面可以访问
- [ ] 后端API响应正常
- [ ] 数据库连接正常
- [ ] 用户可以正常登录

**🎉 恭喜！房地产市场景气度分析系统在CentOS上部署成功！**

访问地址: **http://your-server-ip**