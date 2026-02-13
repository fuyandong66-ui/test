package com.venuebooking.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.venuebooking.dto.LoginDTO;
import com.venuebooking.dto.ResponseDTO;
import com.venuebooking.entity.SysUser;
import com.venuebooking.service.SysUserService;
import com.venuebooking.utils.JwtUtils;

import javax.validation.Valid;

/**
 * 认证控制器
 *
 * @author VenueBooking
 */
@RestController
@RequestMapping("/api/auth")
public class AuthController {

    @Autowired
    private AuthenticationManager authenticationManager;

    @Autowired
    private SysUserService sysUserService;

    @Autowired
    private JwtUtils jwtUtils;

    /**
     * 用户登录
     */
    @PostMapping("/login")
    public ResponseDTO login(@Valid @RequestBody LoginDTO loginDTO) {
        try {
            // 认证用户
            Authentication authentication = authenticationManager.authenticate(
                new UsernamePasswordAuthenticationToken(loginDTO.getUsername(), loginDTO.getPassword())
            );
            
            // 设置认证信息到上下文
            SecurityContextHolder.getContext().setAuthentication(authentication);
            
            // 获取用户信息
            SysUser user = sysUserService.getByUsername(loginDTO.getUsername());
            
            // 生成JWT token
            String token = jwtUtils.generateToken(user.getId(), user.getUsername());
            
            // 构建响应
            LoginResponse loginResponse = new LoginResponse(user.getUsername(), token);
            return ResponseDTO.success(loginResponse);
            
        } catch (Exception e) {
            return ResponseDTO.error("用户名或密码错误");
        }
    }

    /**
     * 登录响应类
     */
    public static class LoginResponse {
        private String username;
        private String token;

        public LoginResponse(String username, String token) {
            this.username = username;
            this.token = token;
        }

        public String getUsername() {
            return username;
        }

        public void setUsername(String username) {
            this.username = username;
        }

        public String getToken() {
            return token;
        }

        public void setToken(String token) {
            this.token = token;
        }
    }
}