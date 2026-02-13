#!/bin/bash

echo "=== Simple Start Script ==="
echo "Starting venue booking system services..."
echo ""

# 检查端口是否被占用
check_port() {
    if lsof -i:$1 > /dev/null 2>&1; then
        echo "Error: Port $1 is already in use. Please stop the process using this port."
        exit 1
    fi
}

# 检查必要端口
check_port 8080
check_port 3000

echo "✓ Required ports are available."
echo ""

# 启动后端服务
echo "Starting backend service..."
cd backend
mvn spring-boot:run > backend.log 2>&1 &
BACKEND_PID=$!
echo "Backend PID: $BACKEND_PID"
echo "Backend logs: tail -f backend.log"
echo ""

# 等待后端启动
echo "Waiting for backend to start (15 seconds)..."
sleep 15

# 启动前端服务
echo "Starting frontend service..."
cd ../frontend
npm run dev > frontend.log 2>&1 &
FRONTEND_PID=$!
echo "Frontend PID: $FRONTEND_PID"
echo "Frontend logs: tail -f frontend.log"
echo ""

echo "=== Services Started ==="
echo "Backend: http://localhost:8080"
echo "Frontend: http://localhost:3000"
echo ""
echo "To stop services:"
echo "  kill $BACKEND_PID $FRONTEND_PID"
echo ""
echo "Press Ctrl+C to exit..."

# 保持脚本运行
wait