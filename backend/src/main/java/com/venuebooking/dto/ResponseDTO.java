package com.venuebooking.dto;

import lombok.Data;

import java.io.Serializable;

/**
 * 通用响应DTO
 *
 * @author VenueBooking
 */
@Data
public class ResponseDTO<T> implements Serializable {

    private static final long serialVersionUID = 1L;

    /**
     * 状态码
     */
    private Integer code;

    /**
     * 消息
     */
    private String message;

    /**
     * 数据
     */
    private T data;

    /**
     * 成功响应
     */
    public static <T> ResponseDTO<T> success(T data) {
        ResponseDTO<T> response = new ResponseDTO<>();
        response.setCode(200);
        response.setMessage("success");
        response.setData(data);
        return response;
    }

    /**
     * 成功响应（无数据）
     */
    public static <T> ResponseDTO<T> success() {
        return success(null);
    }

    /**
     * 错误响应
     */
    public static <T> ResponseDTO<T> error(Integer code, String message) {
        ResponseDTO<T> response = new ResponseDTO<>();
        response.setCode(code);
        response.setMessage(message);
        return response;
    }

    /**
     * 错误响应（默认状态码）
     */
    public static <T> ResponseDTO<T> error(String message) {
        return error(500, message);
    }

}