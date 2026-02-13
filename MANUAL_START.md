# 手动启动指南

为避免自动启动IDE工具，请按照以下步骤手动启动系统：

## 步骤1：启动后端服务

打开第一个终端窗口，执行：

```bash
# 进入后端目录
cd /home/user/vibecoding/workspace/venue-booking-system/backend

# 构建并启动后端服务
mvn spring-boot:run
```

等待后端服务完全启动（看到"Started VenueBookingApplication"消息）。

## 步骤2：启动前端服务

打开第二个终端窗口，执行：

```bash
# 进入前端目录
cd /home/user/vibecoding/workspace/venue-booking-system/frontend

# 安装依赖（首次运行需要）
npm install

# 启动前端服务
npm run dev
```

## 步骤3：访问系统

- 前端地址：http://localhost:3000
- 后端地址：http://localhost:8080
- 默认登录账号：
  - 用户名：admin
  - 密码：123456

## 常见问题解决

### 端口被占用

如果遇到端口占用问题，可以修改配置：

1. **修改后端端口**：
   - 编辑 `backend/src/main/resources/application.yml`
   - 找到 `server.port` 配置项，修改为其他端口

2. **修改前端端口**：
   - 编辑 `frontend/vite.config.js`
   - 找到 `server.port` 配置项，修改为其他端口

### 数据库连接问题

确保MySQL服务正在运行，并且：
- 数据库 `venue_booking` 已创建
- 用户名和密码正确（在application.yml中配置）

### 停止服务

- 后端服务：在后端终端按 Ctrl+C
- 前端服务：在前端终端按 Ctrl+C