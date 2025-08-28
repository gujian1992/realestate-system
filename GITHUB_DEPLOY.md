# 📦 GitHub部署指南

## 🚀 从GitHub部署到服务器

### 方法1: 直接克隆部署

#### 1. 在服务器上克隆项目
```bash
# 克隆项目
git clone https://github.com/your-username/realestate-system.git
cd realestate-system

# 给脚本执行权限
chmod +x deploy.sh

# 执行部署
./deploy.sh
```

#### 2. 更新项目
```bash
# 拉取最新代码
git pull origin main

# 重新部署
docker-compose down
docker-compose up -d --build
```

### 方法2: 使用GitHub Actions自动部署

#### 1. 创建部署密钥
```bash
# 在本地生成SSH密钥
ssh-keygen -t rsa -b 4096 -C "deploy@realestate-system"

# 将公钥添加到服务器的 ~/.ssh/authorized_keys
# 将私钥添加到GitHub仓库的Secrets中，命名为 DEPLOY_KEY
```

#### 2. 在GitHub仓库中配置Secrets
- `DEPLOY_HOST`: 服务器IP地址
- `DEPLOY_USER`: 服务器用户名
- `DEPLOY_KEY`: SSH私钥
- `DEPLOY_PATH`: 部署路径 (如: /home/user/realestate-system)

#### 3. GitHub Actions会自动部署到服务器

### 方法3: 手动下载部署

#### 1. 下载项目压缩包
```bash
# 下载最新版本
wget https://github.com/your-username/realestate-system/archive/refs/heads/main.zip

# 解压
unzip main.zip
cd realestate-system-main

# 部署
chmod +x deploy.sh
./deploy.sh
```

## 🔧 配置说明

### 环境要求
- CentOS 7+ / Ubuntu 18.04+
- Docker 20.10+
- Docker Compose 1.29+
- 2GB+ 内存

### 端口配置
- 前端: 80
- 后端: 8080
- 数据库: 3306

### 默认账号
- 管理员: admin / admin123
- 用户: testuser / user123

## 📞 技术支持

如有问题，请在GitHub仓库中提交Issue：
https://github.com/your-username/realestate-system/issues