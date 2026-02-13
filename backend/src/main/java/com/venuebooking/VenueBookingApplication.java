package com.venuebooking;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.context.annotation.ComponentScan;

/**
 * 场地预约管理系统应用程序入口
 *
 * @author VenueBooking
 */
@SpringBootApplication
@ComponentScan(basePackages = {"com.venuebooking"})
public class VenueBookingApplication {

    public static void main(String[] args) {
        SpringApplication.run(VenueBookingApplication.class, args);
    }

}