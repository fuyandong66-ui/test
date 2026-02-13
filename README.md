# 场地预约管理系统

基于Spring Boot和Vue的现代化场地预约管理系统，提供便捷的场地预约、管理和查询服务。

## 技术栈

- **后端**：Spring Boot 2.7.x、MyBatis-Plus、MySQL 8.0、Redis、Spring Security、JWT
- **前端**：Vue 3、Element Plus、ECharts、Axios、Pinia

## 快速开始

### 1. 环境准备

- JDK 8+
- Maven 3.6+
- MySQL 8.0+
- Node.js 14+
- Redis (可选，用于缓存)

### 2. 数据库初始化

**方法一：使用SQL文件初始化**

1. 创建数据库：
```sql
CREATE DATABASE venue_booking DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

2. 执行初始化SQL脚本：
```bash
mysql -u root -p venue_booking < backend/src/main/resources/init.sql
```

**方法二：系统自动初始化**

系统启动时会自动执行`init.sql`文件初始化数据库（已配置）。

### 3. 配置修改

修改`backend/src/main/resources/application.yml`文件：

```yaml
spring:
  datasource:
    url: jdbc:mysql://localhost:3306/venue_booking?useUnicode=true&characterEncoding=utf-8&useSSL=false&serverTimezone=Asia/Shanghai
    username: root  # 修改为你的数据库用户名
    password: root  # 修改为你的数据库密码
```

### 4. 启动后端服务

```bash
cd backend
mvn clean spring-boot:run
```

后端服务将在 `http://localhost:8080` 启动。

### 5. 启动前端服务

```bash
cd frontend
npm install  # 首次运行需要安装依赖
npm run dev
```

前端服务将在 `http://localhost:3000` 启动。

## 系统功能

### 核心功能

- **用户管理**：注册、登录、权限控制
- **场地管理**：场地信息维护、分类、状态更新
- **预约系统**：时段选择、预约申请、审批流程、取消预约
- **日历视图**：直观展示场地占用情况、个人预约记录
- **通知系统**：预约状态变更、冲突提醒、即将开始的预约提醒
- **数据可视化**：场地利用率统计、热门时段分析、预约趋势图表

### 特色功能

- **AI智能推荐**：基于用户历史预约习惯推荐合适场地和时段
- **响应式设计**：适配各种设备屏幕
- **完整的权限管理**：基于RBAC的权限控制体系

## 初始账号

系统初始化后提供以下账号：

- **超级管理员**
  - 用户名：`admin`
  - 密码：`123456`

- **普通用户**
  - 用户名：`user`
  - 密码：`123456`

## 项目结构

### 后端结构

```
backend/
├── src/main/java/com/venuebooking/
│   ├── controller/     # 控制器层
│   ├── service/        # 服务层
│   ├── dao/            # 数据访问层
│   ├── entity/         # 实体类
│   ├── dto/            # 数据传输对象
│   ├── config/         # 配置类
│   ├── utils/          # 工具类
│   ├── exception/      # 异常处理
│   └── handler/        # 处理器
└── src/main/resources/
    ├── application.yml # 应用配置
    └── init.sql        # 数据库初始化脚本
```

### 前端结构

```
frontend/
├── src/
│   ├── assets/         # 静态资源
│   ├── components/     # 通用组件
│   ├── views/          # 页面组件
│   ├── router/         # 路由配置
│   ├── store/          # 状态管理
│   ├── api/            # API接口
│   ├── utils/          # 工具类
│   ├── directives/     # 自定义指令
│   └── guards/         # 路由守卫
├── public/             # 公共资源
├── index.html          # HTML入口
└── vite.config.js      # Vite配置
```

## 开发指南

### 后端开发

1. **添加新实体**：在 `entity/` 目录下创建实体类
2. **添加数据访问层**：在 `dao/` 目录下创建Mapper接口
3. **添加服务层**：在 `service/` 目录下创建服务接口和实现类
4. **添加控制器**：在 `controller/` 目录下创建控制器类

### 前端开发

1. **添加新页面**：在 `views/` 目录下创建页面组件
2. **添加路由**：在 `router/index.js` 中配置路由
3. **添加API接口**：在 `api/` 目录下创建API接口文件
4. **添加状态管理**：在 `store/modules/` 目录下创建状态管理模块

## 部署说明

### 生产环境部署

#### 后端部署

```bash
cd backend
mvn clean package
java -jar target/venue-booking-system-1.0.0.jar
```

#### 前端部署

```bash
cd frontend
npm run build
```

将 `dist` 目录下的文件部署到Nginx等静态资源服务器。

### Docker部署（推荐）

项目提供了Dockerfile和docker-compose.yml文件，支持Docker部署：

```bash
docker-compose up -d
```

## 许可证

MIT License