package com.venuebooking.filter;

import com.fasterxml.jackson.databind.ObjectMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.web.authentication.WebAuthenticationDetailsSource;
import org.springframework.stereotype.Component;
import org.springframework.web.filter.OncePerRequestFilter;

import com.venuebooking.dto.ResponseDTO;
import com.venuebooking.utils.JwtUtils;

import javax.servlet.FilterChain;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * JWT授权过滤器
 *
 * @author VenueBooking
 */
@Component
public class JwtAuthorizationFilter extends OncePerRequestFilter {

    @Autowired
    private JwtUtils jwtUtils;

    @Autowired
    private UserDetailsService userDetailsService;

    @Override
    protected void doFilterInternal(HttpServletRequest request, HttpServletResponse response, FilterChain chain) throws ServletException, IOException {
        // 获取请求头中的token
        String token = request.getHeader("Authorization");

        // 如果token为空或者不以Bearer开头，则继续过滤链
        if (token == null || !token.startsWith("Bearer ")) {
            chain.doFilter(request, response);
            return;
        }

        try {
            // 提取token
            token = token.substring(7);

            // 解析token
            Long userId = jwtUtils.getUserId(token);
            String username = jwtUtils.getUsername(token);

            // 如果token已过期，则返回错误
            if (jwtUtils.isExpired(token)) {
                ResponseDTO<String> responseDTO = ResponseDTO.error(401, "token已过期");
                response.setContentType("application/json;charset=UTF-8");
                response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
                response.getWriter().write(new ObjectMapper().writeValueAsString(responseDTO));
                return;
            }

            // 获取用户信息
            UserDetails userDetails = userDetailsService.loadUserByUsername(username);

            // 创建认证令牌
            UsernamePasswordAuthenticationToken authenticationToken = new UsernamePasswordAuthenticationToken(
                    userDetails, null, userDetails.getAuthorities());
            authenticationToken.setDetails(new WebAuthenticationDetailsSource().buildDetails(request));

            // 设置认证信息到安全上下文
            SecurityContextHolder.getContext().setAuthentication(authenticationToken);

            // 继续过滤链
            chain.doFilter(request, response);
        } catch (Exception e) {
            // 如果解析token失败，则返回错误
            ResponseDTO<String> responseDTO = ResponseDTO.error(401, "无效的token");
            response.setContentType("application/json;charset=UTF-8");
            response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
            response.getWriter().write(new ObjectMapper().writeValueAsString(responseDTO));
        }
    }

}