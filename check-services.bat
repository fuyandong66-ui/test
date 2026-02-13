@echo off
chcp 65001
echo =================================
echo Checking Services Status
echo =================================
echo.

echo Checking if backend is running on port 8080...
netstat -ano | findstr :8080 >nul
if %errorlevel% equ 0 (
    echo ✓ Backend service is running on port 8080
    echo.
    echo Access URL: http://localhost:8080
    echo.
) else (
    echo ✗ Backend service is NOT running on port 8080
    echo Please check if MySQL is running and start backend first.
    echo.
)

echo Checking if frontend is running on port 3000...
netstat -ano | findstr :3000 >nul
if %errorlevel% equ 0 (
    echo ✓ Frontend service is running on port 3000
    echo.
    echo Access URL: http://localhost:3000
    echo.
) else (
    echo ✗ Frontend service is NOT running on port 3000
    echo Please make sure backend is running first, then start frontend.
    echo.
)

echo =================================
echo Common Issues and Solutions:
echo =================================
echo.
echo 1. MySQL not running:
echo    - Start MySQL service
echo    - Make sure database 'venue_booking' exists
echo.
echo 2. Port conflicts:
echo    - Check if other programs are using ports 8080 or 3000
echo    - Use 'netstat -ano | findstr :8080' to check port usage
echo.
echo 3. Dependency issues:
echo    - Make sure Java, Maven, Node.js are properly installed
echo    - Run 'npm install' in frontend directory if needed
echo.
echo 4. Database connection error:
echo    - Check database credentials in application.yml
echo    - Default: username=root, password=root
echo.
echo Press any key to exit...
pause >nul