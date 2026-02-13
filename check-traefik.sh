#!/bin/bash

echo "=== Checking for Traefik Configuration ==="

# 检查系统服务
echo "Checking system services..."
if systemctl list-unit-files | grep -i traefik; then
    echo "Found Traefik system service!"
    systemctl status traefik 2>/dev/null || echo "Cannot get Traefik status"
else
    echo "No Traefik system service found."
fi
echo ""

# 检查Docker配置
echo "Checking Docker containers..."
if command -v docker &> /dev/null; then
    if docker ps | grep -i traefik; then
        echo "Found Traefik Docker container!"
        docker ps | grep -i traefik
    else
        echo "No Traefik Docker container found."
    fi
else
    echo "Docker not installed."
fi
echo ""

# 检查npm全局包
echo "Checking global npm packages..."
if command -v npm &> /dev/null; then
    if npm list -g | grep -i traefik; then
        echo "Found Traefik in global npm packages!"
        npm list -g | grep -i traefik
    else
        echo "No Traefik in global npm packages."
    fi
fi
echo ""

# 检查环境变量
echo "Checking environment variables..."
env | grep -i traefik || echo "No Traefik-related environment variables found."
echo ""

# 检查端口占用
echo "Checking port usage..."
lsof -i :80 -i :443 -i :8080 -i :3000 2>/dev/null || echo "Cannot check port usage (need root privileges)"
echo ""

echo "=== Check Complete ==="