package com.carrepair.dao.impl;

import com.carrepair.dao.VehicleDAO;
import com.carrepair.entity.Vehicle;
import com.carrepair.utils.DBUtil;

import java.sql.*;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

public class VehicleDAOImpl implements VehicleDAO {

    @Override
    public boolean addVehicle(Vehicle vehicle) {
        Connection conn = null;
        PreparedStatement ps = null;
        int result = 0;
        
        try {
            conn = DBUtil.getConnection();
            String sql = "INSERT INTO vehicles (model, license_plate, color, customer_id) VALUES (?, ?, ?, ?)";
            ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
            ps.setString(1, vehicle.getModel());
            ps.setString(2, vehicle.getLicensePlate());
            ps.setString(3, vehicle.getColor());
            ps.setInt(4, vehicle.getCustomerId());
            
            result = ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(null, ps, conn);
        }
        
        return result > 0;
    }

    @Override
    public boolean updateVehicle(Vehicle vehicle) {
        Connection conn = null;
        PreparedStatement ps = null;
        int result = 0;
        
        try {
            conn = DBUtil.getConnection();
            String sql = "UPDATE vehicles SET model=?, license_plate=?, color=?, customer_id=? WHERE id=?";
            ps = conn.prepareStatement(sql);
            ps.setString(1, vehicle.getModel());
            ps.setString(2, vehicle.getLicensePlate());
            ps.setString(3, vehicle.getColor());
            ps.setInt(4, vehicle.getCustomerId());
            ps.setInt(5, vehicle.getId());
            
            result = ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(null, ps, conn);
        }
        
        return result > 0;
    }

    @Override
    public boolean deleteVehicle(int id) {
        Connection conn = null;
        PreparedStatement ps = null;
        int result = 0;
        
        try {
            conn = DBUtil.getConnection();
            String sql = "DELETE FROM vehicles WHERE id = ?";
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
    public Vehicle findById(int id) {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        Vehicle vehicle = null;
        
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM vehicles WHERE id = ?";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, id);
            rs = ps.executeQuery();
            
            if (rs.next()) {
                vehicle = new Vehicle();
                vehicle.setId(rs.getInt("id"));
                vehicle.setModel(rs.getString("model"));
                vehicle.setLicensePlate(rs.getString("license_plate"));
                vehicle.setColor(rs.getString("color"));
                vehicle.setCustomerId(rs.getInt("customer_id"));
                
                java.sql.Timestamp timestamp = rs.getTimestamp("registration_time");
                if (timestamp != null) {
                    vehicle.setRegistrationTime(new Date(timestamp.getTime()));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(rs, ps, conn);
        }
        
        return vehicle;
    }

    @Override
    public Vehicle findByLicensePlate(String licensePlate) {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        Vehicle vehicle = null;
        
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM vehicles WHERE license_plate = ?";
            ps = conn.prepareStatement(sql);
            ps.setString(1, licensePlate);
            rs = ps.executeQuery();
            
            if (rs.next()) {
                vehicle = new Vehicle();
                vehicle.setId(rs.getInt("id"));
                vehicle.setModel(rs.getString("model"));
                vehicle.setLicensePlate(rs.getString("license_plate"));
                vehicle.setColor(rs.getString("color"));
                vehicle.setCustomerId(rs.getInt("customer_id"));
                
                java.sql.Timestamp timestamp = rs.getTimestamp("registration_time");
                if (timestamp != null) {
                    vehicle.setRegistrationTime(new Date(timestamp.getTime()));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(rs, ps, conn);
        }
        
        return vehicle;
    }

    @Override
    public List<Vehicle> findAll() {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        List<Vehicle> vehicles = new ArrayList<>();
        
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT v.*, c.name as customer_name FROM vehicles v LEFT JOIN customers c ON v.customer_id = c.id ORDER BY v.registration_time DESC";
            ps = conn.prepareStatement(sql);
            rs = ps.executeQuery();
            
            while (rs.next()) {
                Vehicle vehicle = new Vehicle();
                vehicle.setId(rs.getInt("id"));
                vehicle.setModel(rs.getString("model"));
                vehicle.setLicensePlate(rs.getString("license_plate"));
                vehicle.setColor(rs.getString("color"));
                vehicle.setCustomerId(rs.getInt("customer_id"));
                
                java.sql.Timestamp timestamp = rs.getTimestamp("registration_time");
                if (timestamp != null) {
                    vehicle.setRegistrationTime(new Date(timestamp.getTime()));
                }
                
                vehicles.add(vehicle);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(rs, ps, conn);
        }
        
        return vehicles;
    }

    @Override
    public List<Vehicle> findByCustomerId(int customerId) {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        List<Vehicle> vehicles = new ArrayList<>();
        
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM vehicles WHERE customer_id = ? ORDER BY registration_time DESC";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, customerId);
            rs = ps.executeQuery();
            
            while (rs.next()) {
                Vehicle vehicle = new Vehicle();
                vehicle.setId(rs.getInt("id"));
                vehicle.setModel(rs.getString("model"));
                vehicle.setLicensePlate(rs.getString("license_plate"));
                vehicle.setColor(rs.getString("color"));
                vehicle.setCustomerId(rs.getInt("customer_id"));
                
                java.sql.Timestamp timestamp = rs.getTimestamp("registration_time");
                if (timestamp != null) {
                    vehicle.setRegistrationTime(new Date(timestamp.getTime()));
                }
                
                vehicles.add(vehicle);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(rs, ps, conn);
        }
        
        return vehicles;
    }

    @Override
    public List<Vehicle> findByPage(int offset, int pageSize) {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        List<Vehicle> vehicles = new ArrayList<>();
        
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT v.*, c.name as customer_name FROM vehicles v LEFT JOIN customers c ON v.customer_id = c.id ORDER BY v.registration_time DESC LIMIT ?, ?";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, offset);
            ps.setInt(2, pageSize);
            rs = ps.executeQuery();
            
            while (rs.next()) {
                Vehicle vehicle = new Vehicle();
                vehicle.setId(rs.getInt("id"));
                vehicle.setModel(rs.getString("model"));
                vehicle.setLicensePlate(rs.getString("license_plate"));
                vehicle.setColor(rs.getString("color"));
                vehicle.setCustomerId(rs.getInt("customer_id"));
                
                java.sql.Timestamp timestamp = rs.getTimestamp("registration_time");
                if (timestamp != null) {
                    vehicle.setRegistrationTime(new Date(timestamp.getTime()));
                }
                
                vehicles.add(vehicle);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(rs, ps, conn);
        }
        
        return vehicles;
    }

    @Override
    public int getTotalCount() {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        int count = 0;
        
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT COUNT(*) FROM vehicles";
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
    public List<Vehicle> findByLicensePlateLike(String licensePlate) {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        List<Vehicle> vehicles = new ArrayList<>();
        
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM vehicles WHERE license_plate LIKE ? ORDER BY registration_time DESC";
            ps = conn.prepareStatement(sql);
            ps.setString(1, "%" + licensePlate + "%");
            rs = ps.executeQuery();
            
            while (rs.next()) {
                Vehicle vehicle = new Vehicle();
                vehicle.setId(rs.getInt("id"));
                vehicle.setModel(rs.getString("model"));
                vehicle.setLicensePlate(rs.getString("license_plate"));
                vehicle.setColor(rs.getString("color"));
                vehicle.setCustomerId(rs.getInt("customer_id"));
                
                java.sql.Timestamp timestamp = rs.getTimestamp("registration_time");
                if (timestamp != null) {
                    vehicle.setRegistrationTime(new Date(timestamp.getTime()));
                }
                
                vehicles.add(vehicle);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(rs, ps, conn);
        }
        
        return vehicles;
    }

    @Override
    public List<Vehicle> findByModel(String model) {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        List<Vehicle> vehicles = new ArrayList<>();
        
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM vehicles WHERE model LIKE ? ORDER BY registration_time DESC";
            ps = conn.prepareStatement(sql);
            ps.setString(1, "%" + model + "%");
            rs = ps.executeQuery();
            
            while (rs.next()) {
                Vehicle vehicle = new Vehicle();
                vehicle.setId(rs.getInt("id"));
                vehicle.setModel(rs.getString("model"));
                vehicle.setLicensePlate(rs.getString("license_plate"));
                vehicle.setColor(rs.getString("color"));
                vehicle.setCustomerId(rs.getInt("customer_id"));
                
                java.sql.Timestamp timestamp = rs.getTimestamp("registration_time");
                if (timestamp != null) {
                    vehicle.setRegistrationTime(new Date(timestamp.getTime()));
                }
                
                vehicles.add(vehicle);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(rs, ps, conn);
        }
        
        return vehicles;
    }
    
    @Override
    public int getCountByCustomerId(int customerId) {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        int count = 0;
        
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT COUNT(*) FROM vehicles WHERE customer_id = ?";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, customerId);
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
}