@echo off
chcp 65001
echo =================================
echo Starting Backend Service
echo =================================
echo.
echo Make sure MySQL is running before starting!
echo.
echo Backend will start in this window...
echo.

REM Check if Java is installed
java -version >nul 2>&1
if %errorlevel% neq 0 (
    echo ✗ Error: Java is not installed or not in PATH
    echo Please install Java 8 or higher and add it to PATH
    echo.
    pause
    exit /b 1
)

REM Check if Maven is installed
mvn -version >nul 2>&1
if %errorlevel% neq 0 (
    echo ✗ Error: Maven is not installed or not in PATH
    echo Please install Maven 3.6 or higher and add it to PATH
    echo.
    pause
    exit /b 1
)

cd backend

REM Check if pom.xml exists
if not exist pom.xml (
    echo ✗ Error: pom.xml not found in backend directory
    echo Please check if you are in the correct directory
    echo.
    pause
    exit /b 1
)

echo Running: mvn spring-boot:run
echo.
echo =================================
echo DO NOT CLOSE THIS WINDOW
echo =================================
echo.
echo If you see errors, they will be displayed below:
echo =================================
echo.

REM Run Maven with error handling
mvn spring-boot:run || (
    echo.
    echo =================================
    echo ✗ ERROR OCCURRED!
    echo =================================
    echo.
    echo Common issues:
    echo 1. MySQL is not running
    echo 2. Database 'venue_booking' does not exist
    echo 3. Java/Maven version incompatible
    echo 4. Port 8080 is already in use
    echo.
    echo Please check the error messages above and fix the issue.
    echo.
    echo Press any key to exit...
    pause
    exit /b 1
)

echo.
echo =================================
echo Backend service stopped
echo =================================
echo.
echo Press any key to exit...
pause