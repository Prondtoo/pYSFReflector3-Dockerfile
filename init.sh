#!/bin/bash

echo "🚀 开始初始化 pYSFReflector3 目录与权限..."

# 1. 创建配置和日志目录
mkdir -p ./config
mkdir -p ./log

# 2. 创建文本配置文件
touch ./config/pysfreflector.ini
touch ./config/deny.db

# 3. 初始化 TinyDB 格式的数据库文件
# 为了防止 Python 启动时因为读取空文件而报错，这里填入合法的空 JSON 结构
if [ ! -s ./config/home.db ]; then
  echo '{"_default": {}}' > ./config/home.db
  echo "📄 已初始化 home.db"
fi

if [ ! -s ./config/dgid.json ]; then
  echo '{"_default": {}}' > ./config/dgid.json
  echo "📄 已初始化 dgid.json"
fi

# 4. 设置宿主机文件权限
# 将目录及内部所有文件的所属用户和组改为 10232 (对应容器内的 ysfuser)
echo "🔒 正在配置权限 (可能需要 sudo 密码)..."
sudo chown -R 10232:10232 ./config ./log

echo "✅ 目录和文件初始化完成！"
echo "---------------------------------------------------"
echo "下一步："
echo "1. 请将配置内容粘贴到 ./config/pysfreflector.ini"
echo "2. 执行 docker compose up -d --build 启动服务"
echo "3. 在 ./log 目录下查看运行日志"
