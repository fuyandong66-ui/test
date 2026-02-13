@echo off
cls
echo =================================
echo 检查Java开发环境
echo =================================
echo.

echo 1. 检查Java版本...
java -version
echo.

echo 2. 检查Java编译器...
javac -version
if %errorlevel% equ 0 (
    echo ✓ JDK编译器已安装
) else (
    echo ✗ 未找到JDK编译器，请安装JDK
)
echo.

echo 3. 检查JAVA_HOME环境变量...
echo JAVA_HOME=%JAVA_HOME%
if defined JAVA_HOME (
    echo 检查JAVA_HOME目录内容...
    dir "%JAVA_HOME%\bin" | findstr /i "javac.exe"
    if %errorlevel% equ 0 (
        echo ✓ JAVA_HOME配置正确，包含编译器
    ) else (
        echo ✗ JAVA_HOME可能指向JRE而不是JDK
    )
) else (
    echo ✗ JAVA_HOME环境变量未设置
)
echo.

echo 4. 检查Path环境变量中的Java路径...
echo %PATH% | findstr /i java
echo.

echo 5. 检查Maven版本和使用的Java...
mvn -version
echo.

echo =================================
echo 检查完成
echo =================================
echo.
echo 如果显示"未找到JDK编译器"，请：
echo 1. 卸载当前的JRE
echo 2. 安装完整的JDK 8
echo 3. 正确配置JAVA_HOME环境变量
echo.
pause