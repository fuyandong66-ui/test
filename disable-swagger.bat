@echo off
cls
echo =================================
echo 禁用Swagger配置
echo =================================
echo.

cd backend

echo 创建Swagger配置类...
echo.

mkdir -p src/main/java/com/venuebooking/config 2>nul

echo 写入Swagger配置类...
echo package com.venuebooking.config; > src/main/java/com/venuebooking/config/SwaggerConfig.java
echo. >> src/main/java/com/venuebooking/config/SwaggerConfig.java
echo import org.springframework.context.annotation.Configuration; >> src/main/java/com/venuebooking/config/SwaggerConfig.java
echo import org.springframework.context.annotation.Profile; >> src/main/java/com/venuebooking/config/SwaggerConfig.java
echo import springfox.documentation.swagger2.annotations.EnableSwagger2; >> src/main/java/com/venuebooking/config/SwaggerConfig.java
echo. >> src/main/java/com/venuebooking/config/SwaggerConfig.java
echo /** >> src/main/java/com/venuebooking/config/SwaggerConfig.java
echo  * Swagger配置类 >> src/main/java/com/venuebooking/config/SwaggerConfig.java
echo  * 仅在dev环境启用Swagger >> src/main/java/com/venuebooking/config/SwaggerConfig.java
echo  */ >> src/main/java/com/venuebooking/config/SwaggerConfig.java
echo @Configuration >> src/main/java/com/venuebooking/config/SwaggerConfig.java
echo @Profile("dev") >> src/main/java/com/venuebooking/config/SwaggerConfig.java
echo @EnableSwagger2 >> src/main/java/com/venuebooking/config/SwaggerConfig.java
echo public class SwaggerConfig { >> src/main/java/com/venuebooking/config/SwaggerConfig.java
echo     // Swagger配置，仅在dev环境启用 >> src/main/java/com/venuebooking/config/SwaggerConfig.java
echo } >> src/main/java/com/venuebooking/config/SwaggerConfig.java

echo 修改application.yml配置文件...
echo.

echo # Spring Boot 应用配置 > src/main/resources/application.yml.new
echo spring: >> src/main/resources/application.yml.new
echo   # 应用名称 >> src/main/resources/application.yml.new
echo   application: >> src/main/resources/application.yml.new
echo     name: venue-booking-system >> src/main/resources/application.yml.new
echo   # 允许循环依赖（临时解决方案） >> src/main/resources/application.yml.new
echo   main: >> src/main/resources/application.yml.new
echo     allow-circular-references: true >> src/main/resources/application.yml.new
echo   # 数据库配置 >> src/main/resources/application.yml.new
echo   datasource: >> src/main/resources/application.yml.new
echo     url: jdbc:mysql://localhost:3306/venue_booking?useUnicode=true&characterEncoding=utf-8&useSSL=false&serverTimezone=Asia/Shanghai >> src/main/resources/application.yml.new
echo     username: root >> src/main/resources/application.yml.new
echo     password: root >> src/main/resources/application.yml.new
echo     driver-class-name: com.mysql.cj.jdbc.Driver >> src/main/resources/application.yml.new
echo   # Redis配置 - 设置为可选 >> src/main/resources/application.yml.new
echo   redis: >> src/main/resources/application.yml.new
echo     host: localhost >> src/main/resources/application.yml.new
echo     port: 6379 >> src/main/resources/application.yml.new
echo     password: >> src/main/resources/application.yml.new
echo     database: 0 >> src/main/resources/application.yml.new
echo     # 连接超时时间设置长一些 >> src/main/resources/application.yml.new
echo     timeout: 5000 >> src/main/resources/application.yml.new
echo     lettuce: >> src/main/resources/application.yml.new
echo       pool: >> src/main/resources/application.yml.new
echo         max-active: 8 >> src/main/resources/application.yml.new
echo         max-wait: 5000 >> src/main/resources/application.yml.new
echo         max-idle: 8 >> src/main/resources/application.yml.new
echo         min-idle: 0 >> src/main/resources/application.yml.new
echo   # RabbitMQ配置 >> src/main/resources/application.yml.new
echo   rabbitmq: >> src/main/resources/application.yml.new
echo     host: localhost >> src/main/resources/application.yml.new
echo     port: 5672 >> src/main/resources/application.yml.new
echo     username: guest >> src/main/resources/application.yml.new
echo     password: guest >> src/main/resources/application.yml.new
echo     virtual-host: / >> src/main/resources/application.yml.new
echo   # 国际化配置 >> src/main/resources/application.yml.new
echo   messages: >> src/main/resources/application.yml.new
echo     basename: i18n/messages >> src/main/resources/application.yml.new
echo     encoding: UTF-8 >> src/main/resources/application.yml.new
echo   # 文件上传配置 >> src/main/resources/application.yml.new
echo   servlet: >> src/main/resources/application.yml.new
echo     multipart: >> src/main/resources/application.yml.new
echo       max-file-size: 10MB >> src/main/resources/application.yml.new
echo       max-request-size: 100MB >> src/main/resources/application.yml.new
echo. >> src/main/resources/application.yml.new
echo # MyBatis-Plus配置 >> src/main/resources/application.yml.new
echo mybatis-plus: >> src/main/resources/application.yml.new
echo   # 实体扫描 >> src/main/resources/application.yml.new
echo   type-aliases-package: com.venuebooking.entity >> src/main/resources/application.yml.new
echo   # 映射文件位置 >> src/main/resources/application.yml.new
echo   mapper-locations: classpath*:mapper/**/*.xml >> src/main/resources/application.yml.new
echo   # 全局配置 >> src/main/resources/application.yml.new
echo   global-config: >> src/main/resources/application.yml.new
echo     # 数据库相关配置 >> src/main/resources/application.yml.new
echo     db-config: >> src/main/resources/application.yml.new
echo       # 主键类型 >> src/main/resources/application.yml.new
echo       id-type: AUTO >> src/main/resources/application.yml.new
echo       # 逻辑删除字段名 >> src/main/resources/application.yml.new
echo       logic-delete-field: deleted >> src/main/resources/application.yml.new
echo       # 逻辑删除值 >> src/main/resources/application.yml.new
echo       logic-delete-value: 1 >> src/main/resources/application.yml.new
echo       # 逻辑未删除值 >> src/main/resources/application.yml.new
echo       logic-not-delete-value: 0 >> src/main/resources/application.yml.new
echo     # 刷新mapper 调试神器 >> src/main/resources/application.yml.new
echo     refresh: true >> src/main/resources/application.yml.new
echo   # 配置项 >> src/main/resources/application.yml.new
echo   configuration: >> src/main/resources/application.yml.new
echo     # 日志 >> src/main/resources/application.yml.new
echo     log-impl: org.apache.ibatis.logging.stdout.StdOutImpl >> src/main/resources/application.yml.new
echo     # 驼峰命名转换 >> src/main/resources/application.yml.new
echo     map-underscore-to-camel-case: true >> src/main/resources/application.yml.new
echo     # 缓存 >> src/main/resources/application.yml.new
echo     cache-enabled: false >> src/main/resources/application.yml.new
echo     # 懒加载 >> src/main/resources/application.yml.new
echo     lazy-loading-enabled: false >> src/main/resources/application.yml.new
echo     # 按需加载 >> src/main/resources/application.yml.new
echo     aggressive-lazy-loading: false >> src/main/resources/application.yml.new
echo. >> src/main/resources/application.yml.new
echo # 服务器配置 >> src/main/resources/application.yml.new
echo server: >> src/main/resources/application.yml.new
echo   # 端口 >> src/main/resources/application.yml.new
echo   port: 8080 >> src/main/resources/application.yml.new
echo   # 会话超时时间 >> src/main/resources/application.yml.new
echo   servlet: >> src/main/resources/application.yml.new
echo     session: >> src/main/resources/application.yml.new
echo       timeout: 30m >> src/main/resources/application.yml.new
echo   # 编码 >> src/main/resources/application.yml.new
echo   tomcat: >> src/main/resources/application.yml.new
echo     uri-encoding: UTF-8 >> src/main/resources/application.yml.new
echo. >> src/main/resources/application.yml.new
echo # 日志配置 >> src/main/resources/application.yml.new
echo logging: >> src/main/resources/application.yml.new
echo   # 日志级别 >> src/main/resources/application.yml.new
echo   level: >> src/main/resources/application.yml.new
echo     root: info >> src/main/resources/application.yml.new
echo     com.venuebooking: debug >> src/main/resources/application.yml.new
echo   # 日志文件 >> src/main/resources/application.yml.new
echo   file: >> src/main/resources/application.yml.new
echo     name: logs/venue-booking-system.log >> src/main/resources/application.yml.new
echo     max-size: 10MB >> src/main/resources/application.yml.new
echo     max-history: 7 >> src/main/resources/application.yml.new
echo. >> src/main/resources/application.yml.new
echo # JWT配置 >> src/main/resources/application.yml.new
echo jwt: >> src/main/resources/application.yml.new
echo   # 密钥 >> src/main/resources/application.yml.new
echo   secret: venue-booking-system-secret-key >> src/main/resources/application.yml.new
echo   # 过期时间(毫秒) >> src/main/resources/application.yml.new
echo   expire: 86400000 >> src/main/resources/application.yml.new
echo   # 刷新时间(毫秒) >> src/main/resources/application.yml.new
echo   refresh: 43200000 >> src/main/resources/application.yml.new
echo. >> src/main/resources/application.yml.new
echo # 自定义配置 >> src/main/resources/application.yml.new
echo venue: >> src/main/resources/application.yml.new
echo   # 上传路径 >> src/main/resources/application.yml.new
echo   upload-path: /data/upload >> src/main/resources/application.yml.new
echo   # 跨域配置 >> src/main/resources/application.yml.new
echo   cors: >> src/main/resources/application.yml.new
echo     allowed-origins: "*" >> src/main/resources/application.yml.new
echo     allowed-methods: "*" >> src/main/resources/application.yml.new
echo     allowed-headers: "*" >> src/main/resources/application.yml.new
echo     max-age: 3600 >> src/main/resources/application.yml.new

echo 备份原始配置文件...
copy src/main/resources/application.yml src/main/resources/application.yml.bak.swagger >nul 2>&1

echo 替换配置文件...
move /Y src/main/resources/application.yml.new src/main/resources/application.yml >nul 2>&1

echo.
echo =================================
echo Swagger配置已修改完成
echo =================================
echo.
echo 现在Swagger已被设置为仅在dev环境启用。
echo 应用应该能够正常启动了。
echo.
echo 请重新运行 start-backend-simple.bat 启动服务。
echo.
echo 注意：API文档功能将不可用，但不影响核心业务功能。
echo.
pause