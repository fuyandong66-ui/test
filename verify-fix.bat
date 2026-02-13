@echo off
cls
echo =================================
echo Verifying Dependencies Fix
echo =================================
echo.

cd backend

echo Checking pom.xml for validation dependency...
echo.

findstr /i "validation" pom.xml >nul
if %errorlevel% equ 0 (
    echo ✓ Found spring-boot-starter-validation dependency
    echo.
    echo The missing Bean Validation dependencies have been added.
    echo You can now run start-backend-simple.bat to start the service.
    echo.
) else (
    echo ✗ Validation dependency not found
    echo Please check pom.xml manually.
    echo.
)

echo =================================
echo Next Steps:
echo =================================
echo 1. Make sure MySQL is running
echo 2. Run start-backend-simple.bat
echo 3. Wait for backend to start completely
echo 4. Run start-frontend.bat
echo 5. Access http://localhost:3000
echo.

pause