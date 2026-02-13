package com.venuebooking.filter;

import com.fasterxml.jackson.databind.ObjectMapper;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.AuthenticationException;
import org.springframework.security.web.authentication.UsernamePasswordAuthenticationFilter;

import com.venuebooking.dto.LoginDTO;
import com.venuebooking.dto.ResponseDTO;
import com.venuebooking.entity.SysUser;
import com.venuebooking.utils.JwtUtils;

import javax.servlet.FilterChain;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.InputStream;

/**
 * JWT认证过滤器
 *
 * @author VenueBooking
 */
public class JwtAuthenticationFilter extends UsernamePasswordAuthenticationFilter {

    private JwtUtils jwtUtils;

    public JwtAuthenticationFilter() {
        this.jwtUtils = new JwtUtils();
        // 设置登录请求路径
        setFilterProcessesUrl("/api/auth/login");
    }

    @Override
    public Authentication attemptAuthentication(HttpServletRequest request, HttpServletResponse response) throws AuthenticationException {
        try {
            // 从请求体中获取登录信息
            InputStream inputStream = request.getInputStream();
            LoginDTO loginDTO = new ObjectMapper().readValue(inputStream, LoginDTO.class);

            // 创建认证令牌
            UsernamePasswordAuthenticationToken token = new UsernamePasswordAuthenticationToken(
                    loginDTO.getUsername(), loginDTO.getPassword());

            // 设置认证详情
            setDetails(request, token);

            // 调用认证管理器进行认证
            return getAuthenticationManager().authenticate(token);
        } catch (IOException e) {
            throw new RuntimeException("登录失败", e);
        }
    }

    @Override
    protected void successfulAuthentication(HttpServletRequest request, HttpServletResponse response, FilterChain chain, Authentication authResult) throws IOException, ServletException {
        // 获取认证成功的用户信息
        SysUser user = (SysUser) authResult.getPrincipal();

        // 生成JWT token
        String token = jwtUtils.generateToken(user.getId(), user.getUsername());

        // 构建响应数据
        ResponseDTO<String> responseDTO = ResponseDTO.success(token);

        // 设置响应头
        response.setContentType("application/json;charset=UTF-8");
        response.getWriter().write(new ObjectMapper().writeValueAsString(responseDTO));
    }

    @Override
    protected void unsuccessfulAuthentication(HttpServletRequest request, HttpServletResponse response, AuthenticationException failed) throws IOException, ServletException {
        // 构建错误响应数据
        ResponseDTO<String> responseDTO = ResponseDTO.error("登录失败：" + failed.getMessage());

        // 设置响应头
        response.setContentType("application/json;charset=UTF-8");
        response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
        response.getWriter().write(new ObjectMapper().writeValueAsString(responseDTO));
    }

}