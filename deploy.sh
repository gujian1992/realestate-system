#!/bin/bash

# 房地产市场景气系统 Docker 部署脚本（简化版）

echo "🏠 房地产市场景气系统 Docker 部署开始..."

# 检查Docker和Docker Compose是否安装
if ! command -v docker &> /dev/null; then
    echo "❌ Docker 未安装，请先安装 Docker"
    exit 1
fi

if ! command -v docker-compose &> /dev/null; then
    echo "❌ Docker Compose 未安装，请先安装 Docker Compose"
    exit 1
fi

# 停止并删除现有容器
echo "🛑 停止现有服务..."
docker-compose down

# 删除旧镜像（可选）
read -p "是否删除旧镜像以重新构建？(y/N): " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo "🗑️ 删除旧镜像..."
    docker-compose down --rmi all
fi

# 构建并启动服务
echo "🔨 构建并启动服务..."
docker-compose up -d --build

# 等待服务启动
echo "⏳ 等待服务启动..."
sleep 30

# 检查服务状态
echo "📊 检查服务状态..."
docker-compose ps

# 显示日志
echo "📋 显示服务日志..."
docker-compose logs --tail=50

echo ""
echo "🎉 部署完成！"
echo "📱 前端访问地址: http://localhost"
echo "🔧 后端API地址: http://localhost/api"
echo "🗄️ 数据库连接: localhost:3306"
echo ""
echo "📝 Docker环境数据库配置:"
echo "   数据库: realestate_analysis"
echo "   用户名: realestate"
echo "   密码: realestate123"
echo ""
echo "📝 应用默认账号:"
echo "   管理员: admin / admin123"
echo "   用户: testuser / user123"
echo ""
echo "🔍 常用命令:"
echo "   查看日志: docker-compose logs -f [service_name]"
echo "   重启服务: docker-compose restart [service_name]"
echo "   停止服务: docker-compose down"
echo "   进入容器: docker-compose exec [service_name] bash"