@echo off
cls
echo =================================
echo Debug Backend Service
echo =================================
echo.
echo This script will run the backend with debug logging
echo to help identify startup issues.
echo.

cd backend

echo Running: mvn spring-boot:run -e
echo.
echo =================================
echo FULL ERROR LOGS WILL BE SHOWN BELOW
echo =================================
echo.

REM Run Maven with debug and error logging enabled
mvn spring-boot:run -e

echo.
echo =================================
echo Backend service stopped
echo =================================
echo.
echo Exit code: %errorlevel%
echo.
echo If you see "Application finished with exit code: 1",
echo check the logs above for specific error messages.
echo.
echo Common issues:
echo 1. Database connection failure
echo 2. Port conflicts
echo 3. Missing dependencies
echo 4. Configuration errors
echo.
echo Press any key to exit...
pause