#!/bin/bash

# 房地产市场景气度分析系统 - 生产环境部署脚本
# 使用方法: ./deploy-prod.sh [start|stop|restart|update|backup|logs]

set -e

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# 项目配置
PROJECT_NAME="realestate-system"
COMPOSE_FILE="docker-compose.prod.yml"

# 日志函数
log_info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

log_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

log_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

log_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# 检查依赖
check_dependencies() {
    log_info "检查系统依赖..."
    
    if ! command -v docker &> /dev/null; then
        log_error "Docker 未安装，请先安装 Docker"
        exit 1
    fi
    
    if ! command -v docker-compose &> /dev/null; then
        log_error "Docker Compose 未安装，请先安装 Docker Compose"
        exit 1
    fi
    
    log_success "依赖检查完成"
}

# 检查环境配置
check_environment() {
    log_info "检查环境配置..."
    
    # 检查docker-compose文件是否存在
    if [ ! -f "$COMPOSE_FILE" ]; then
        log_error "未找到 $COMPOSE_FILE 文件"
        exit 1
    fi
    
    log_success "环境配置检查完成"
}

# 创建必要目录
create_directories() {
    log_info "创建必要目录..."
    
    mkdir -p mysql/conf.d
    mkdir -p nginx/ssl
    mkdir -p backups
    mkdir -p logs
    
    log_success "目录创建完成"
}

# 启动服务
start_services() {
    log_info "启动生产环境服务..."
    
    # 拉取最新镜像
    docker-compose -f $COMPOSE_FILE pull
    
    # 构建并启动服务
    docker-compose -f $COMPOSE_FILE up -d --build
    
    log_info "等待服务启动..."
    sleep 30
    
    # 检查服务状态
    if docker-compose -f $COMPOSE_FILE ps | grep -q "Up"; then
        log_success "服务启动成功！"
        show_service_info
    else
        log_error "服务启动失败，请检查日志"
        docker-compose -f $COMPOSE_FILE logs --tail=50
        exit 1
    fi
}

# 停止服务
stop_services() {
    log_info "停止服务..."
    docker-compose -f $COMPOSE_FILE down
    log_success "服务已停止"
}

# 重启服务
restart_services() {
    log_info "重启服务..."
    docker-compose -f $COMPOSE_FILE restart
    log_success "服务已重启"
}

# 更新服务
update_services() {
    log_info "更新服务..."
    
    # 备份数据
    backup_data
    
    # 拉取最新代码
    if [ -d ".git" ]; then
        log_info "拉取最新代码..."
        git pull
    fi
    
    # 重新构建并启动
    docker-compose -f $COMPOSE_FILE down
    docker-compose -f $COMPOSE_FILE up -d --build
    
    log_success "服务更新完成"
}

# 备份数据
backup_data() {
    log_info "备份数据库..."
    
    BACKUP_DIR="backups"
    BACKUP_FILE="$BACKUP_DIR/mysql_backup_$(date +%Y%m%d_%H%M%S).sql"
    
    mkdir -p $BACKUP_DIR
    
    if docker-compose -f $COMPOSE_FILE ps mysql | grep -q "Up"; then
        docker-compose -f $COMPOSE_FILE exec -T mysql mysqldump \
            -u root -p${MYSQL_ROOT_PASSWORD:-RealEstate2024!@#} \
            --single-transaction --routines --triggers \
            realestate_analysis > $BACKUP_FILE
        
        # 压缩备份文件
        gzip $BACKUP_FILE
        
        log_success "数据库备份完成: ${BACKUP_FILE}.gz"
        
        # 清理旧备份（保留7天）
        find $BACKUP_DIR -name "*.gz" -mtime +7 -delete
    else
        log_error "MySQL服务未运行，无法备份"
    fi
}

# 查看日志
show_logs() {
    local service=${1:-""}
    
    if [ -n "$service" ]; then
        log_info "查看 $service 服务日志..."
        docker-compose -f $COMPOSE_FILE logs -f $service
    else
        log_info "查看所有服务日志..."
        docker-compose -f $COMPOSE_FILE logs -f
    fi
}

# 显示服务信息
show_service_info() {
    echo ""
    log_success "🎉 房地产市场景气度分析系统部署完成！"
    echo ""
    echo "📊 服务状态:"
    docker-compose -f $COMPOSE_FILE ps
    echo ""
    echo "🌐 访问地址:"
    echo "   前端: http://$(hostname -I | awk '{print $1}')"
    echo "   API:  http://$(hostname -I | awk '{print $1}')/api"
    echo ""
    echo "👤 默认账号:"
    echo "   管理员: admin / admin123"
    echo "   用户:   testuser / user123"
    echo ""
    echo "🔧 管理命令:"
    echo "   查看状态: docker-compose -f $COMPOSE_FILE ps"
    echo "   查看日志: docker-compose -f $COMPOSE_FILE logs -f [service]"
    echo "   重启服务: docker-compose -f $COMPOSE_FILE restart [service]"
    echo ""
}

# 系统监控
monitor_system() {
    log_info "系统资源监控..."
    
    echo "📊 Docker容器状态:"
    docker stats --no-stream --format "table {{.Container}}\t{{.CPUPerc}}\t{{.MemUsage}}\t{{.NetIO}}\t{{.BlockIO}}"
    
    echo ""
    echo "💾 磁盘使用情况:"
    df -h
    
    echo ""
    echo "🐳 Docker磁盘使用:"
    docker system df
}

# SSL证书配置
setup_ssl() {
    log_info "配置SSL证书..."
    
    read -p "请输入域名: " domain
    read -p "请输入邮箱: " email
    
    if [ -z "$domain" ] || [ -z "$email" ]; then
        log_error "域名和邮箱不能为空"
        exit 1
    fi
    
    # 安装certbot
    if ! command -v certbot &> /dev/null; then
        log_info "安装 Certbot..."
        if command -v apt &> /dev/null; then
            sudo apt update && sudo apt install -y certbot
        elif command -v yum &> /dev/null; then
            sudo yum install -y certbot
        else
            log_error "无法自动安装 Certbot，请手动安装"
            exit 1
        fi
    fi
    
    # 获取证书
    sudo certbot certonly --standalone -d $domain --email $email --agree-tos --non-interactive
    
    # 复制证书到项目目录
    sudo cp /etc/letsencrypt/live/$domain/fullchain.pem nginx/ssl/cert.pem
    sudo cp /etc/letsencrypt/live/$domain/privkey.pem nginx/ssl/key.pem
    sudo chown $(whoami):$(whoami) nginx/ssl/*.pem
    
    log_success "SSL证书配置完成"
}

# 主函数
main() {
    echo "🏠 房地产市场景气度分析系统 - 生产环境部署工具"
    echo "=================================================="
    
    case "${1:-start}" in
        "start")
            check_dependencies
            check_environment
            create_directories
            start_services
            ;;
        "stop")
            stop_services
            ;;
        "restart")
            restart_services
            ;;
        "update")
            update_services
            ;;
        "backup")
            backup_data
            ;;
        "logs")
            show_logs $2
            ;;
        "monitor")
            monitor_system
            ;;
        "ssl")
            setup_ssl
            ;;
        "status")
            docker-compose -f $COMPOSE_FILE ps
            ;;
        *)
            echo "使用方法: $0 [start|stop|restart|update|backup|logs|monitor|ssl|status]"
            echo ""
            echo "命令说明:"
            echo "  start   - 启动所有服务（默认）"
            echo "  stop    - 停止所有服务"
            echo "  restart - 重启所有服务"
            echo "  update  - 更新并重新部署"
            echo "  backup  - 备份数据库"
            echo "  logs    - 查看日志 (可指定服务名)"
            echo "  monitor - 系统资源监控"
            echo "  ssl     - 配置SSL证书"
            echo "  status  - 查看服务状态"
            ;;
    esac
}

# 执行主函数
main "$@"