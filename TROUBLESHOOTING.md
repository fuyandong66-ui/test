# 故障排除指南

## 无法访问网页的常见原因

### 1. 服务未正确启动

**检查方法：**
- 双击 `check-services.bat` 检查服务状态
- 查看启动窗口中的错误信息

**解决方案：**
- 确保两个启动窗口都保持打开状态
- 检查窗口中是否有错误信息
- 按照错误信息进行修复

### 2. MySQL数据库问题

**检查方法：**
- 确认MySQL服务是否正在运行
- 检查后端启动窗口中的数据库连接错误

**解决方案：**
```bash
# 启动MySQL服务（Windows）
net start mysql

# 或使用XAMPP、WAMP等工具启动MySQL
```

**创建数据库：**
```sql
CREATE DATABASE venue_booking DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

### 3. 端口冲突

**检查方法：**
```bash
# 检查8080端口
netstat -ano | findstr :8080

# 检查3000端口
netstat -ano | findstr :3000
```

**解决方案：**
- 关闭占用端口的程序
- 或修改配置文件中的端口号

### 4. 依赖项问题

**检查Java环境：**
```bash
java -version
# 应该显示Java 8或更高版本
```

**检查Maven环境：**
```bash
mvn -version
# 应该显示Maven 3.6或更高版本
```

**检查Node.js环境：**
```bash
node -v
# 应该显示Node.js 14或更高版本
```

### 5. 前端依赖安装

如果前端启动失败，可能需要安装依赖：

```bash
cd frontend
npm install
```

### 6. 数据库连接配置

检查 `backend/src/main/resources/application.yml` 文件：

```yaml
spring:
  datasource:
    url: jdbc:mysql://localhost:3306/venue_booking?useUnicode=true&characterEncoding=utf-8&useSSL=false&serverTimezone=Asia/Shanghai
    username: root  # 确保用户名正确
    password: root  # 确保密码正确
```

## 正确的启动顺序

1. **首先启动MySQL服务**
2. **然后启动后端服务**：双击 `start-backend.bat`
3. **等待后端完全启动**：看到 "Started VenueBookingApplication" 消息
4. **最后启动前端服务**：双击 `start-frontend.bat`

## 查看日志

- **后端日志**：在后端启动窗口中查看
- **前端日志**：在前端启动窗口中查看
- **访问日志**：在浏览器开发者工具的网络标签中查看

## 常见错误信息及解决方法

### 后端错误

1. **数据库连接失败**
   - 错误：`Could not get JDBC Connection`
   - 解决：检查MySQL是否启动，用户名密码是否正确

2. **端口被占用**
   - 错误：`Address already in use`
   - 解决：关闭占用8080端口的程序

### 前端错误

1. **无法连接后端**
   - 错误：`Network Error` 或 `ECONNREFUSED`
   - 解决：确保后端服务正在运行

2. **依赖缺失**
   - 错误：`Cannot find module`
   - 解决：在frontend目录下运行 `npm install`

## 手动启动命令

如果脚本仍然有问题，可以手动执行以下命令：

**启动后端：**
```bash
cd backend
mvn spring-boot:run
```

**启动前端：**
```bash
cd frontend
npm install  # 首次运行需要
npm run dev
```

## 联系方式

如果问题仍然无法解决，请提供以下信息寻求帮助：
- 操作系统版本
- Java、Maven、Node.js版本
- 启动窗口中的错误信息
- check-services.bat 的输出结果