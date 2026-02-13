@echo off
chcp 65001
echo ================================
echo Venue Booking System
echo ================================
echo.

java -version >nul 2>&1
if %errorlevel% neq 0 (
    echo Error: Java not found. Please install JDK 8+
    pause
    exit /b 1
)

mvn -version >nul 2>&1
if %errorlevel% neq 0 (
    echo Error: Maven not found. Please install Maven 3.6+
    pause
    exit /b 1
)

node -version >nul 2>&1
if %errorlevel% neq 0 (
    echo Error: Node.js not found. Please install Node.js 14+
    pause
    exit /b 1
)

echo Environment check passed!
echo.

mkdir logs >nul 2>&1

echo Starting backend service...
start "Backend" cmd /k "cd backend && mvn spring-boot:run"

echo Waiting for backend to start...
timeout /t 15 /nobreak >nul

echo Starting frontend service...
start "Frontend" cmd /k "cd frontend && npm run dev"

echo.
echo ================================
echo Services started successfully!
echo Backend: http://localhost:8080
echo Frontend: http://localhost:3000
echo.
echo Default login:
echo   - Username: admin
echo   - Password: 123456
echo.
echo Press any key to exit...
pause >nul