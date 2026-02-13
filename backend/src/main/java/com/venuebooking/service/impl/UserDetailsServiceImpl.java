package com.venuebooking.service.impl;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.core.userdetails.User;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.stereotype.Service;

import com.venuebooking.entity.SysUser;
import com.venuebooking.service.SysUserService;

import java.util.Collections;

/**
 * Spring Security UserDetailsService实现
 *
 * @author VenueBooking
 */
@Service
public class UserDetailsServiceImpl implements UserDetailsService {

    @Autowired
    private SysUserService sysUserService;

    @Override
    public UserDetails loadUserByUsername(String username) throws UsernameNotFoundException {
        // 根据用户名获取用户信息
        SysUser user = sysUserService.getByUsername(username);
        
        if (user == null) {
            throw new UsernameNotFoundException("用户不存在: " + username);
        }
        
        // 检查用户状态
        if (user.getStatus() != 1) {
            throw new UsernameNotFoundException("用户已被禁用: " + username);
        }
        
        // 构建用户权限（这里简化处理，实际应该从数据库查询用户角色和权限）
        // 由于系统刚初始化，暂时给所有用户ADMIN权限
        SimpleGrantedAuthority authority = new SimpleGrantedAuthority("ROLE_ADMIN");
        
        // 创建UserDetails对象
        return new User(
            user.getUsername(),
            user.getPassword(),
            Collections.singletonList(authority)
        );
    }
}