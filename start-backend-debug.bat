@echo off
cls
echo =================================
echo Starting Backend Service (Debug Mode)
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

echo Running: mvn spring-boot:run -e
echo.
echo =================================
echo DO NOT CLOSE THIS WINDOW
echo =================================
echo.
echo Detailed error logs will be shown below:
echo =================================
echo.

REM Run Maven with error output to see detailed errors
mvn spring-boot:run -e

echo.
echo =================================
echo Backend service stopped
echo =================================
echo.
echo Common startup issues:
echo 1. MySQL connection failed
echo 2. Database 'venue_booking' not found
echo 3. Port 8080 already in use
echo 4. Redis connection failed (if configured)
echo 5. Invalid database credentials
echo.
echo Check the error messages above for specific details.
echo.
echo Press any key to exit...
pause