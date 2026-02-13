# JDK安装配置指南

## 问题分析

错误信息：`No compiler is provided in this environment. Perhaps you are running on a JRE rather than a JDK?`

**原因**：系统中只安装了JRE（Java运行时环境），但Maven编译Java代码需要JDK（Java开发工具包）。

## JRE vs JDK 的区别

- **JRE (Java Runtime Environment)**：只能运行Java程序，不能编译Java源代码
- **JDK (Java Development Kit)**：包含JRE，还提供编译器(javac)、调试器等开发工具

## Windows系统安装JDK 8

### 方法一：Oracle JDK（推荐）

1. **下载JDK 8**：
   - 访问：https://www.oracle.com/java/technologies/downloads/#java8-windows
   - 下载Windows x64 Installer (.exe)

2. **安装JDK**：
   - 双击下载的安装文件
   - 默认安装路径：`C:\Program Files\Java\jdk1.8.0_xxx`
   - 一路点击"下一步"完成安装

3. **配置环境变量**：
   - 右键"此电脑" → "属性" → "高级系统设置" → "环境变量"
   - 在"系统变量"中点击"新建"：
     - 变量名：`JAVA_HOME`
     - 变量值：`C:\Program Files\Java\jdk1.8.0_xxx`（替换为实际安装路径）
   - 编辑"Path"变量，添加：`%JAVA_HOME%\bin`

### 方法二：OpenJDK（免费开源）

1. **下载OpenJDK 8**：
   - 访问：https://adoptium.net/temurin/releases/?version=8
   - 下载Windows x64 Installer

2. **安装步骤**：与Oracle JDK类似

## 验证安装

1. **打开命令提示符**（Win+R → cmd → 回车）

2. **检查Java版本**：
   ```bash
   java -version
   ```
   应该显示类似：
   ```
   java version "1.8.0_381"
   Java(TM) SE Runtime Environment (build 1.8.0_381-b09)
   Java HotSpot(TM) 64-Bit Server VM (build 25.381-b09, mixed mode)
   ```

3. **检查JDK编译器**：
   ```bash
   javac -version
   ```
   如果显示版本信息，说明JDK安装成功！

## 常见问题解决

### 问题1：找不到javac命令

**解决**：检查环境变量配置是否正确
- 确认JAVA_HOME指向JDK目录（不是JRE目录）
- 确认Path中包含了`%JAVA_HOME%\bin`
- 重启命令提示符窗口

### 问题2：多个Java版本冲突

**解决**：
- 卸载不需要的Java版本
- 确保JAVA_HOME指向正确的JDK版本
- 检查Path变量中Java相关路径的顺序

### 问题3：Maven仍然报错

**解决**：
- 重启计算机使环境变量生效
- 检查Maven使用的Java版本：
  ```bash
  mvn -version
  ```
  确保显示的Java版本是JDK而不是JRE

## 快速验证脚本

创建一个`check-java.bat`文件：

```batch
@echo off
echo 检查Java环境...
echo.

java -version
echo.

echo 检查Java编译器...
javac -version
echo.

echo 检查JAVA_HOME环境变量...
echo JAVA_HOME=%JAVA_HOME%
echo.

echo 检查Path中的Java路径...
echo %PATH% | findstr /i java
echo.

echo 检查Maven使用的Java...
mvn -version
echo.

pause
```

双击运行此脚本查看详细的Java环境信息。

## 完成后

安装配置完成后，重新运行：
```bash
start-backend-simple.bat
```

系统应该能够正常编译和启动后端服务了。