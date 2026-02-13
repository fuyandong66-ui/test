package com.venuebooking.controller;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

import com.venuebooking.dto.ResponseDTO;

/**
 * 首页控制器
 *
 * @author VenueBooking
 */
@RestController
public class HomeController {

    /**
     * 首页欢迎信息
     */
    @GetMapping("/")
    public ResponseDTO home() {
        HomeInfo homeInfo = new HomeInfo();
        return ResponseDTO.success(homeInfo);
    }

    /**
     * 健康检查接口
     */
    @GetMapping("/health")
    public ResponseDTO health() {
        return ResponseDTO.success();
    }

    /**
     * 首页信息类
     */
    public static class HomeInfo {
        private String name = "场地预约管理系统";
        private String version = "1.0.0";
        private String description = "现代化的场地预约管理系统，支持用户管理、场地管理、预约申请等功能";
        private String apiBaseUrl = "/api";
        private String loginUrl = "/api/auth/login";

        public String getName() {
            return name;
        }

        public void setName(String name) {
            this.name = name;
        }

        public String getVersion() {
            return version;
        }

        public void setVersion(String version) {
            this.version = version;
        }

        public String getDescription() {
            return description;
        }

        public void setDescription(String description) {
            this.description = description;
        }

        public String getApiBaseUrl() {
            return apiBaseUrl;
        }

        public void setApiBaseUrl(String apiBaseUrl) {
            this.apiBaseUrl = apiBaseUrl;
        }

        public String getLoginUrl() {
            return loginUrl;
        }

        public void setLoginUrl(String loginUrl) {
            this.loginUrl = loginUrl;
        }
    }
}