package com.carrepair.dao.impl;

import com.carrepair.dao.CustomerDAO;
import com.carrepair.entity.Customer;
import com.carrepair.utils.DBUtil;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

public class CustomerDAOImpl implements CustomerDAO {

    @Override
    public boolean addCustomer(Customer customer) {
        Connection conn = null;
        PreparedStatement ps = null;
        int result = 0;
        
        try {
            conn = DBUtil.getConnection();
            String sql = "INSERT INTO customers (user_id, name, gender, id_card, phone, email) VALUES (?, ?, ?, ?, ?, ?)";
            ps = conn.prepareStatement(sql);
            ps.setObject(1, customer.getUserId());
            ps.setString(2, customer.getName());
            ps.setString(3, customer.getGender());
            ps.setString(4, customer.getIdCard());
            ps.setString(5, customer.getPhone());
            ps.setString(6, customer.getEmail());
            
            result = ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(null, ps, conn);
        }
        
        return result > 0;
    }

    @Override
    public boolean updateCustomer(Customer customer) {
        Connection conn = null;
        PreparedStatement ps = null;
        int result = 0;
        
        try {
            conn = DBUtil.getConnection();
            String sql = "UPDATE customers SET user_id=?, name=?, gender=?, id_card=?, phone=?, email=? WHERE id=?";
            ps = conn.prepareStatement(sql);
            ps.setObject(1, customer.getUserId());
            ps.setString(2, customer.getName());
            ps.setString(3, customer.getGender());
            ps.setString(4, customer.getIdCard());
            ps.setString(5, customer.getPhone());
            ps.setString(6, customer.getEmail());
            ps.setInt(7, customer.getId());
            
            result = ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(null, ps, conn);
        }
        
        return result > 0;
    }

    @Override
    public boolean deleteCustomer(int id) {
        Connection conn = null;
        PreparedStatement ps = null;
        int result = 0;
        
        try {
            conn = DBUtil.getConnection();
            String sql = "DELETE FROM customers WHERE id = ?";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, id);
            
            result = ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(null, ps, conn);
        }
        
        return result > 0;
    }

    @Override
    public Customer findById(int id) {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        Customer customer = null;
        
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM customers WHERE id = ?";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, id);
            rs = ps.executeQuery();
            
            if (rs.next()) {
                customer = extractCustomerFromResultSet(rs);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(rs, ps, conn);
        }
        
        return customer;
    }

    @Override
    public Customer findByIdCard(String idCard) {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        Customer customer = null;
        
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM customers WHERE id_card = ?";
            ps = conn.prepareStatement(sql);
            ps.setString(1, idCard);
            rs = ps.executeQuery();
            
            if (rs.next()) {
                customer = extractCustomerFromResultSet(rs);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(rs, ps, conn);
        }
        
        return customer;
    }

    @Override
    public Customer findByUserId(int userId) {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        Customer customer = null;
        
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM customers WHERE user_id = ?";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, userId);
            rs = ps.executeQuery();
            
            if (rs.next()) {
                customer = extractCustomerFromResultSet(rs);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(rs, ps, conn);
        }
        
        return customer;
    }

    @Override
    public List<Customer> findAll() {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        List<Customer> customers = new ArrayList<>();
        
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM customers ORDER BY created_time DESC";
            ps = conn.prepareStatement(sql);
            rs = ps.executeQuery();
            
            while (rs.next()) {
                customers.add(extractCustomerFromResultSet(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(rs, ps, conn);
        }
        
        return customers;
    }

    @Override
    public List<Customer> findByPage(int offset, int pageSize) {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        List<Customer> customers = new ArrayList<>();
        
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM customers ORDER BY created_time DESC LIMIT ?, ?";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, offset);
            ps.setInt(2, pageSize);
            rs = ps.executeQuery();
            
            while (rs.next()) {
                customers.add(extractCustomerFromResultSet(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(rs, ps, conn);
        }
        
        return customers;
    }

    @Override
    public int getTotalCount() {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        int count = 0;
        
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT COUNT(*) FROM customers";
            ps = conn.prepareStatement(sql);
            rs = ps.executeQuery();
            
            if (rs.next()) {
                count = rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(rs, ps, conn);
        }
        
        return count;
    }

    @Override
    public List<Customer> findByName(String name) {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        List<Customer> customers = new ArrayList<>();
        
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM customers WHERE name LIKE ? ORDER BY created_time DESC";
            ps = conn.prepareStatement(sql);
            ps.setString(1, "%" + name + "%");
            rs = ps.executeQuery();
            
            while (rs.next()) {
                customers.add(extractCustomerFromResultSet(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(rs, ps, conn);
        }
        
        return customers;
    }
    
    /**
     * 从ResultSet中提取Customer对象（避免代码重复）
     */
    private Customer extractCustomerFromResultSet(ResultSet rs) throws SQLException {
        Customer customer = new Customer();
        customer.setId(rs.getInt("id"));
        
        // 处理user_id（可能为null）
        int userId = rs.getInt("user_id");
        if (!rs.wasNull()) {
            customer.setUserId(userId);
        }
        
        customer.setName(rs.getString("name"));
        customer.setGender(rs.getString("gender"));
        customer.setIdCard(rs.getString("id_card"));
        customer.setPhone(rs.getString("phone"));
        customer.setEmail(rs.getString("email"));
        
        java.sql.Timestamp timestamp = rs.getTimestamp("created_time");
        if (timestamp != null) {
            customer.setCreatedTime(new Date(timestamp.getTime()));
        }
        
        return customer;
    }
}