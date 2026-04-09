#!/bin/bash
# ==========================================
# 自动化全栈部署脚本 (SOP)
# 使用前提: 将 zip, jar, tar 和此脚本放在同一目录下
# ==========================================

echo "🚀 开始全栈自动化部署..."

# 1. 部署前端 (Nginx)
echo "📦 [1/4] 正在部署前端..."
FRONT_DIR="/app/mk/nginx/nginx-1.20.1/front"
# 备份老前端 (可选，防止回滚)
mv $FRONT_DIR ${FRONT_DIR}_bak_$(date +%Y%m%d%H%M%S) 2>/dev/null
mkdir -p $FRONT_DIR
unzip -q frontend-dist.zip -d /tmp/frontend_temp
cp -r /tmp/frontend_temp/dist/* $FRONT_DIR/
rm -rf /tmp/frontend_temp
echo "✅ 前端资源已更新至 $FRONT_DIR"

# 2. 部署 Python (Docker)
echo "🐳 [2/4] 正在更新 Python AI 镜像..."
docker load -i langgraph-brain.tar
# 假设你的 docker-compose.yml 在 /app/python-ai 目录下，请根据实际情况修改
cd /app/python-ai
docker-compose down
docker-compose up -d
cd - > /dev/null
echo "✅ Python AI 容器已重启 (端口 8202)"

# 3. 部署 Java (裸机)
echo "☕ [3/4] 正在更新 Java 服务..."
# 假设你的 java 运行目录在 /app/java-bff，请根据实际情况修改
JAVA_DIR="/app/java-bff"
cp *.jar $JAVA_DIR/
cd $JAVA_DIR
# 调用你之前的管理脚本重启
sh management.sh restart
cd - > /dev/null
echo "✅ Java 服务已重启 (端口 8201)"

# 4. 重载 Nginx (网关)
echo "🌐 [4/4] 正在平滑重载 Nginx 网关..."
/app/mk/nginx/nginx-1.20.1/sbin/nginx -s reload
echo "✅ Nginx 网关已重载 (端口 8200)"

echo "🎉 部署全部完成！请访问 http://你的IP:8200 验证。"