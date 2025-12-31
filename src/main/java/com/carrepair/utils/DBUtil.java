package com.carrepair.utils;

import com.mchange.v2.c3p0.ComboPooledDataSource;

import java.beans.PropertyVetoException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

/**
 * 数据库工具类
 * 使用 C3P0 连接池提供数据库连接
 */
public class DBUtil {
    // C3P0 连接池数据源
    private static ComboPooledDataSource dataSource;
    
    // 数据库配置
    private static final String DRIVER = "com.mysql.cj.jdbc.Driver";
    private static final String URL = "jdbc:mysql://localhost:3306/carrepair_system?useSSL=false&serverTimezone=UTC&characterEncoding=utf8&allowPublicKeyRetrieval=true";
    private static final String USERNAME = "root";
    private static final String PASSWORD = "123456";
    
    static {
        try {
            dataSource = new ComboPooledDataSource();
            // 设置数据库驱动
            dataSource.setDriverClass(DRIVER);
            // 设置数据库连接URL
            dataSource.setJdbcUrl(URL);
            // 设置用户名
            dataSource.setUser(USERNAME);
            // 设置密码
            dataSource.setPassword(PASSWORD);
            
            // 连接池配置
            dataSource.setInitialPoolSize(5);      // 初始连接数
            dataSource.setMinPoolSize(5);          // 最小连接数
            dataSource.setMaxPoolSize(20);         // 最大连接数
            dataSource.setAcquireIncrement(5);     // 每次增加的连接数
            dataSource.setMaxIdleTime(300);        // 最大空闲时间(秒)
            
            System.out.println("C3P0 连接池初始化成功！");
        } catch (PropertyVetoException e) {
            e.printStackTrace();
            throw new RuntimeException("C3P0 连接池初始化失败！", e);
        }
    }
    
    /**
     * 获取数据库连接（从连接池获取）
     */
    public static Connection getConnection() throws SQLException {
        return dataSource.getConnection();
    }
    
    /**
     * 获取数据源
     */
    public static ComboPooledDataSource getDataSource() {
        return dataSource;
    }
    
    /**
     * 关闭ResultSet、PreparedStatement、Connection
     */
    public static void close(ResultSet rs, PreparedStatement ps, Connection conn) {
        if (rs != null) {
            try {
                rs.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
        if (ps != null) {
            try {
                ps.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
        if (conn != null) {
            try {
                conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
    
    /**
     * 关闭ResultSet、Statement、Connection
     */
    public static void close(ResultSet rs, Statement stmt, Connection conn) {
        if (rs != null) {
            try {
                rs.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
        if (stmt != null) {
            try {
                stmt.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
        if (conn != null) {
            try {
                conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
    
    /**
     * 关闭PreparedStatement、Connection
     */
    public static void close(PreparedStatement ps, Connection conn) {
        close(null, ps, conn);
    }
    
    /**
     * 关闭Connection
     */
    public static void close(Connection conn) {
        close(null, (PreparedStatement) null, conn);
    }
}