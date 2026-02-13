package com.venuebooking.config;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Configuration;
import org.springframework.core.io.Resource;
import org.springframework.jdbc.datasource.init.DataSourceInitializer;
import org.springframework.jdbc.datasource.init.ResourceDatabasePopulator;

import javax.sql.DataSource;

/**
 * 数据库配置类
 *
 * @author VenueBooking
 */
@Configuration
public class DatabaseConfig {

    /**
     * 初始化数据库
     *
     * @param dataSource 数据源
     * @param initSql    初始化SQL文件
     * @return DataSourceInitializer
     */
    public DataSourceInitializer dataSourceInitializer(DataSource dataSource, @Value("classpath:init.sql") Resource initSql) {
        DataSourceInitializer initializer = new DataSourceInitializer();
        initializer.setDataSource(dataSource);
        
        ResourceDatabasePopulator populator = new ResourceDatabasePopulator();
        populator.addScript(initSql);
        populator.setIgnoreFailedDrops(true);
        populator.setContinueOnError(true);
        
        initializer.setDatabasePopulator(populator);
        return initializer;
    }
}