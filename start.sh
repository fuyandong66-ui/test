#!/bin/bash

echo "=== Venue Booking System Setup ==="
echo "This script will help you set up and start the venue booking system."
echo ""

# 检查Java环境
if ! command -v java &> /dev/null; then
    echo "Error: Java is not installed. Please install JDK 8 or higher."
    exit 1
fi

# 检查Maven环境
if ! command -v mvn &> /dev/null; then
    echo "Error: Maven is not installed. Please install Maven 3.6 or higher."
    exit 1
fi

# 检查Node.js环境
if ! command -v node &> /dev/null; then
    echo "Error: Node.js is not installed. Please install Node.js 14 or higher."
    exit 1
fi

# 检查npm环境
if ! command -v npm &> /dev/null; then
    echo "Error: npm is not installed. Please install npm."
    exit 1
fi

echo "✓ All required dependencies are installed."
echo ""

# 数据库配置
echo "=== Database Configuration ==="
echo "Please make sure you have MySQL installed and running."
echo "Database name: venue_booking"
echo "The system will automatically create tables and initial data."
echo ""

# 启动后端服务
echo "=== Starting Backend Service ==="
echo "Building and starting the backend service..."
cd backend
mvn clean spring-boot:run &
BACKEND_PID=$!
echo "Backend service started with PID: $BACKEND_PID"
echo ""

# 等待后端服务启动
echo "Waiting for backend service to start..."
sleep 10

# 启动前端服务
echo "=== Starting Frontend Service ==="
echo "Installing dependencies and starting the frontend service..."
cd ../frontend
npm install && npm run dev &
FRONTEND_PID=$!
echo "Frontend service started with PID: $FRONTEND_PID"
echo ""

echo "=== System Started Successfully ==="
echo "Backend service is running at: http://localhost:8080"
echo "Frontend service is running at: http://localhost:3000"
echo "You can access the system at: http://localhost:3000"
echo ""
echo "Default login credentials:"
echo "  - Username: admin"
echo "  - Password: 123456"
echo ""
echo "To stop the services, press Ctrl+C or kill the processes with PIDs: $BACKEND_PID $FRONTEND_PID"
echo ""

# 等待用户输入
read -p "Press Enter to continue..."