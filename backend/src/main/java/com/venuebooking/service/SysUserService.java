package com.venuebooking.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.venuebooking.entity.SysUser;

/**
 * <p>
 * 系统用户 服务类
 * </p>
 *
 * @author VenueBooking
 * @since 2023-09-15
 */
public interface SysUserService extends IService<SysUser> {

    /**
     * 根据用户名获取用户
     *
     * @param username 用户名
     * @return 用户信息
     */
    SysUser getByUsername(String username);

    /**
     * 创建用户
     *
     * @param user 用户信息
     * @return 是否成功
     */
    boolean createUser(SysUser user);

    /**
     * 更新用户
     *
     * @param user 用户信息
     * @return 是否成功
     */
    boolean updateUser(SysUser user);

    /**
     * 删除用户
     *
     * @param id 用户ID
     * @return 是否成功
     */
    boolean deleteUser(Long id);

}