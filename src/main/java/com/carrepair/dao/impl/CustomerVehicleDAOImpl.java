package com.carrepair.dao.impl;

import com.carrepair.dao.CustomerVehicleDAO;
import com.carrepair.utils.DBUtil;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

/**
 * 客户车辆关联DAO实现类
 */
public class CustomerVehicleDAOImpl implements CustomerVehicleDAO {

    @Override
    public boolean addCustomerVehicle(int customerId, int vehicleId) {
        Connection conn = null;
        PreparedStatement ps = null;
        int result = 0;
        
        try {
            conn = DBUtil.getConnection();
            String sql = "INSERT INTO customer_vehicles (customer_id, vehicle_id) VALUES (?, ?)";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, customerId);
            ps.setInt(2, vehicleId);
            
            result = ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(null, ps, conn);
        }
        
        return result > 0;
    }

    @Override
    public boolean deleteCustomerVehicle(int customerId, int vehicleId) {
        Connection conn = null;
        PreparedStatement ps = null;
        int result = 0;
        
        try {
            conn = DBUtil.getConnection();
            String sql = "DELETE FROM customer_vehicles WHERE customer_id = ? AND vehicle_id = ?";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, customerId);
            ps.setInt(2, vehicleId);
            
            result = ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(null, ps, conn);
        }
        
        return result > 0;
    }

    @Override
    public List<Integer> findVehicleIdsByCustomerId(int customerId) {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        List<Integer> vehicleIds = new ArrayList<>();
        
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT vehicle_id FROM customer_vehicles WHERE customer_id = ?";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, customerId);
            rs = ps.executeQuery();
            
            while (rs.next()) {
                vehicleIds.add(rs.getInt("vehicle_id"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(rs, ps, conn);
        }
        
        return vehicleIds;
    }

    @Override
    public List<Integer> findCustomerIdsByVehicleId(int vehicleId) {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        List<Integer> customerIds = new ArrayList<>();
        
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT customer_id FROM customer_vehicles WHERE vehicle_id = ?";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, vehicleId);
            rs = ps.executeQuery();
            
            while (rs.next()) {
                customerIds.add(rs.getInt("customer_id"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(rs, ps, conn);
        }
        
        return customerIds;
    }

    @Override
    public boolean exists(int customerId, int vehicleId) {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        boolean exists = false;
        
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT COUNT(*) FROM customer_vehicles WHERE customer_id = ? AND vehicle_id = ?";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, customerId);
            ps.setInt(2, vehicleId);
            rs = ps.executeQuery();
            
            if (rs.next()) {
                exists = rs.getInt(1) > 0;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(rs, ps, conn);
        }
        
        return exists;
    }

    @Override
    public boolean deleteByCustomerId(int customerId) {
        Connection conn = null;
        PreparedStatement ps = null;
        int result = 0;
        
        try {
            conn = DBUtil.getConnection();
            String sql = "DELETE FROM customer_vehicles WHERE customer_id = ?";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, customerId);
            
            result = ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(null, ps, conn);
        }
        
        return result > 0;
    }

    @Override
    public boolean deleteByVehicleId(int vehicleId) {
        Connection conn = null;
        PreparedStatement ps = null;
        int result = 0;
        
        try {
            conn = DBUtil.getConnection();
            String sql = "DELETE FROM customer_vehicles WHERE vehicle_id = ?";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, vehicleId);
            
            result = ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(null, ps, conn);
        }
        
        return result > 0;
    }
}
