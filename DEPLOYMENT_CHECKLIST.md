# 🚀 Linux服务器部署检查清单

## 📋 部署前准备

### ✅ 服务器环境检查
- [ ] Linux系统版本 (Ubuntu 18.04+/CentOS 7+)
- [ ] 内存 ≥ 2GB (推荐4GB+)
- [ ] 磁盘空间 ≥ 10GB
- [ ] 网络连接正常
- [ ] 服务器可以访问外网

### ✅ 域名和DNS配置 (生产环境)
- [ ] 域名已购买并配置
- [ ] DNS解析指向服务器IP
- [ ] 防火墙开放80和443端口

### ✅ 安全配置
- [ ] 服务器SSH密钥登录
- [ ] 禁用root直接登录
- [ ] 配置防火墙规则
- [ ] 定期安全更新

## 🛠️ 部署步骤

### 1️⃣ 安装Docker环境
```bash
# Ubuntu系统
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

### 2️⃣ 上传项目代码
```bash
# 方法1: Git克隆
git clone <repository-url> realestate-system
cd realestate-system

# 方法2: 文件上传
scp -r ./project user@server:/home/user/realestate-system
```

### 3️⃣ 配置环境变量
```bash
# 复制环境变量模板
cp .env.example .env

# 编辑配置文件
nano .env
```

**重要配置项:**
- `MYSQL_ROOT_PASSWORD` - 数据库root密码
- `MYSQL_PASSWORD` - 应用数据库密码  
- `JWT_SECRET` - JWT密钥
- `DOMAIN_NAME` - 域名 (如果使用SSL)

### 4️⃣ 执行部署
```bash
# 给脚本执行权限
chmod +x deploy-prod.sh

# 启动部署
./deploy-prod.sh start
```

### 5️⃣ 配置SSL证书 (可选)
```bash
# 自动配置Let's Encrypt证书
./deploy-prod.sh ssl
```

## 🔍 部署验证

### ✅ 服务状态检查
```bash
# 查看容器状态
docker-compose -f docker-compose.prod.yml ps

# 查看服务日志
docker-compose -f docker-compose.prod.yml logs -f
```

### ✅ 功能测试
- [ ] 前端页面正常访问: `http://your-server-ip`
- [ ] 后端API正常响应: `http://your-server-ip/api/home/info`
- [ ] 用户登录功能正常
- [ ] 数据库连接正常

### ✅ 性能测试
```bash
# 查看资源使用
docker stats

# 系统资源监控
./deploy-prod.sh monitor
```

## 🔧 生产环境优化

### ✅ 安全加固
- [ ] 修改默认密码
- [ ] 配置SSL证书
- [ ] 设置防火墙规则
- [ ] 启用访问日志

### ✅ 监控配置
- [ ] 设置资源监控
- [ ] 配置日志轮转
- [ ] 设置告警通知
- [ ] 定期备份数据

### ✅ 备份策略
```bash
# 手动备份
./deploy-prod.sh backup

# 设置定时备份
crontab -e
# 添加: 0 2 * * * /path/to/deploy-prod.sh backup
```

## 🚨 故障排除

### 常见问题解决

#### 端口冲突
```bash
# 查看端口占用
sudo netstat -tlnp | grep :80
sudo lsof -i :80

# 停止冲突服务
sudo systemctl stop apache2
sudo systemctl stop nginx
```

#### 内存不足
```bash
# 清理Docker缓存
docker system prune -a -f

# 增加swap空间
sudo fallocate -l 2G /swapfile
sudo chmod 600 /swapfile
sudo mkswap /swapfile
sudo swapon /swapfile
```

#### 数据库连接失败
```bash
# 检查MySQL日志
docker-compose -f docker-compose.prod.yml logs mysql

# 重启MySQL服务
docker-compose -f docker-compose.prod.yml restart mysql
```

#### SSL证书问题
```bash
# 检查证书有效期
openssl x509 -in nginx/ssl/cert.pem -text -noout

# 更新证书
sudo certbot renew
```

## 📊 维护命令

### 日常维护
```bash
# 查看服务状态
./deploy-prod.sh status

# 查看日志
./deploy-prod.sh logs [service-name]

# 重启服务
./deploy-prod.sh restart

# 更新系统
./deploy-prod.sh update
```

### 数据管理
```bash
# 备份数据
./deploy-prod.sh backup

# 进入数据库
docker-compose -f docker-compose.prod.yml exec mysql mysql -u root -p

# 查看数据卷
docker volume ls
```

## 📞 技术支持

### 日志位置
- 应用日志: `docker-compose logs`
- Nginx日志: `nginx_logs` volume
- MySQL日志: `mysql_data` volume

### 监控指标
- CPU使用率 < 80%
- 内存使用率 < 80%  
- 磁盘使用率 < 85%
- 响应时间 < 2秒

---

## ✅ 部署完成确认

部署完成后，请确认以下项目：

- [ ] 所有服务正常运行
- [ ] 前端页面可以正常访问
- [ ] 用户可以正常登录
- [ ] API接口响应正常
- [ ] SSL证书配置正确 (如果使用)
- [ ] 备份策略已设置
- [ ] 监控告警已配置

**🎉 恭喜！房地产市场景气度分析系统部署成功！**

访问地址: **http://your-server-ip** (或 https://your-domain.com)