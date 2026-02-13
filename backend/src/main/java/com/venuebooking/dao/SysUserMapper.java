package com.venuebooking.dao;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.venuebooking.entity.SysUser;
import org.apache.ibatis.annotations.Mapper;

/**
 * <p>
 * 系统用户 Mapper 接口
 * </p>
 *
 * @author VenueBooking
 * @since 2023-09-15
 */
@Mapper
public interface SysUserMapper extends BaseMapper<SysUser> {

}