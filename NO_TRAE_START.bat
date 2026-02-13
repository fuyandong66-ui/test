@echo off
echo ================================
echo Venue Booking System - 无Trae启动脚本
echo ================================
echo.

:: 检查Java环境
java -version >nul 2>&1
if %errorlevel% neq 0 (
    echo 错误: 未找到Java环境，请安装JDK 8或更高版本
    pause
    exit /b 1
)

:: 检查Maven环境
mvn -version >nul 2>&1
if %errorlevel% neq 0 (
    echo 错误: 未找到Maven环境，请安装Maven 3.6或更高版本
    pause
    exit /b 1
)

:: 检查Node.js环境
node -version >nul 2>&1
if %errorlevel% neq 0 (
    echo 错误: 未找到Node.js环境，请安装Node.js 14或更高版本
    pause
    exit /b 1
)

echo 环境检查通过！
echo.

:: 创建日志目录
mkdir logs >nul 2>&1

:: 启动后端服务
echo 正在启动后端服务...
start "Backend Service" cmd /k "cd backend && mvn spring-boot:run > ../logs/backend.log 2>&1"

:: 等待后端启动
echo 等待后端服务启动中...
timeout /t 15 /nobreak >nul

:: 启动前端服务
echo 正在启动前端服务...
start "Frontend Service" cmd /k "cd frontend && npm run dev > ../logs/frontend.log 2>&1"

echo.
echo ================================
echo 服务启动成功！
echo 后端服务地址: http://localhost:8080
echo 前端服务地址: http://localhost:3000
echo.
echo 默认登录账号:
echo   - 用户名: admin
echo   - 密码: 123456
echo.
echo 日志文件:
echo   - 后端日志: logs/backend.log
echo   - 前端日志: logs/frontend.log
echo.
echo 按任意键退出...
pause >nul