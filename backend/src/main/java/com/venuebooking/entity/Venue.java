package com.venuebooking.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;
import lombok.EqualsAndHashCode;
import lombok.experimental.Accessors;

import java.io.Serializable;
import java.time.LocalDateTime;

/**
 * <p>
 * 场地信息
 * </p>
 *
 * @author VenueBooking
 * @since 2023-09-15
 */
@Data
@EqualsAndHashCode(callSuper = false)
@Accessors(chain = true)
@TableName("venue")
public class Venue implements Serializable {

    private static final long serialVersionUID = 1L;

    /**
     * 主键
     */
    @TableId(value = "id", type = IdType.AUTO)
    private Long id;

    /**
     * 场地名称
     */
    private String name;

    /**
     * 场地类型ID
     */
    private Long typeId;

    /**
     * 容量
     */
    private Integer capacity;

    /**
     * 位置
     */
    private String location;

    /**
     * 描述
     */
    private String description;

    /**
     * 设备设施
     */
    private String equipment;

    /**
     * 状态(0:维护中,1:可用)
     */
    private Integer status;

    /**
     * 图片URL(逗号分隔)
     */
    private String imageUrls;

    /**
     * 创建时间
     */
    private LocalDateTime createTime;

    /**
     * 更新时间
     */
    private LocalDateTime updateTime;

}