@echo off
cls
echo =================================
echo Starting Backend Service
echo =================================
echo.
echo Make sure MySQL is running before starting!
echo.

REM Change to backend directory
cd backend

REM Check if we're in the correct directory
if not exist pom.xml (
    echo Error: pom.xml not found!
    echo Please run this script from the venue-booking-system directory.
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

REM Run Maven with the correct goal
mvn spring-boot:run

echo.
echo =================================
echo Backend service stopped
echo =================================
echo.
echo Press any key to exit...
pause