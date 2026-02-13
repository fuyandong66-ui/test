@echo off
cls
echo =================================
echo Database Connection Check
echo =================================
echo.

echo Checking if MySQL is running...
echo.

REM Check if MySQL service is running
sc query MySQL >nul 2>&1
if %errorlevel% equ 0 (
    echo ✓ MySQL service is running
) else (
    sc query MySQL80 >nul 2>&1
    if %errorlevel% equ 0 (
        echo ✓ MySQL80 service is running
    ) else (
        echo ✗ MySQL service is NOT running
        echo.
        echo Please start MySQL service first:
        echo 1. Press Win+R, type 'services.msc' and press Enter
        echo 2. Find MySQL service and click 'Start'
        echo 3. Or use XAMPP/WAMP control panel to start MySQL
        echo.
        pause
        exit /b 1
    )
)

echo.
echo Checking database connection...
echo.

REM Create a simple Java program to test database connection
echo Creating database test program...
echo import java.sql.*; > TestDB.java
echo public class TestDB { >> TestDB.java
echo     public static void main(String[] args) { >> TestDB.java
echo         String url = "jdbc:mysql://localhost:3306/venue_booking?useUnicode=true&characterEncoding=utf-8&useSSL=false&serverTimezone=Asia/Shanghai"; >> TestDB.java
echo         String user = "root"; >> TestDB.java
echo         String password = "root"; >> TestDB.java
echo         >> TestDB.java
echo         try (Connection conn = DriverManager.getConnection(url, user, password)) { >> TestDB.java
echo             System.out.println("✓ Successfully connected to database 'venue_booking'"); >> TestDB.java
echo             >> TestDB.java
echo             // Check if tables exist >> TestDB.java
echo             DatabaseMetaData meta = conn.getMetaData(); >> TestDB.java
echo             ResultSet tables = meta.getTables(null, null, "%", new String[]{"TABLE"}); >> TestDB.java
echo             int tableCount = 0; >> TestDB.java
echo             while (tables.next()) { >> TestDB.java
echo                 tableCount++; >> TestDB.java
echo                 System.out.println("  - Table: " + tables.getString("TABLE_NAME")); >> TestDB.java
echo             } >> TestDB.java
echo             >> TestDB.java
echo             if (tableCount == 0) { >> TestDB.java
echo                 System.out.println("⚠ No tables found. Initialization may be required."); >> TestDB.java
echo             } else { >> TestDB.java
echo                 System.out.println("✓ Found " + tableCount + " tables"); >> TestDB.java
echo             } >> TestDB.java
echo             >> TestDB.java
echo         } catch (SQLException e) { >> TestDB.java
echo             System.out.println("✗ Database connection failed: " + e.getMessage()); >> TestDB.java
echo             System.out.println(); >> TestDB.java
echo             if (e.getMessage().contains("Unknown database")) { >> TestDB.java
echo                 System.out.println("Solution: Create the database first:"); >> TestDB.java
echo                 System.out.println("  CREATE DATABASE venue_booking DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"); >> TestDB.java
echo             } else if (e.getMessage().contains("Access denied")) { >> TestDB.java
echo                 System.out.println("Solution: Check username/password in application.yml"); >> TestDB.java
echo             } else if (e.getMessage().contains("Connection refused")) { >> TestDB.java
echo                 System.out.println("Solution: Make sure MySQL is running on port 3306"); >> TestDB.java
echo             } >> TestDB.java
echo         } >> TestDB.java
echo     } >> TestDB.java
echo } >> TestDB.java

echo Compiling test program...
javac TestDB.java

if %errorlevel% equ 0 (
    echo Running database test...
    echo.
    java TestDB
) else (
    echo ✗ Failed to compile test program
    echo Please make sure JDK is properly installed
)

echo.
echo Cleaning up...
del TestDB.java TestDB.class >nul 2>&1

echo.
echo =================================
echo Database check completed
echo =================================
echo.
echo Press any key to exit...
pause