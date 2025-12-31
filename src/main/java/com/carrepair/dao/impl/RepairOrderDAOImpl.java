package com.carrepair.dao.impl;

import com.carrepair.dao.RepairOrderDAO;
import com.carrepair.entity.RepairOrder;
import com.carrepair.utils.DBUtil;

import java.sql.*;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

public class RepairOrderDAOImpl implements RepairOrderDAO {

    @Override
    public boolean addRepairOrder(RepairOrder repairOrder) {
        Connection conn = null;
        PreparedStatement ps = null;
        int result = 0;
        
        try {
            conn = DBUtil.getConnection();
            String sql = "INSERT INTO repair_orders (order_id, license_plate, total_amount) VALUES (?, ?, ?)";
            ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
            ps.setString(1, repairOrder.getOrderId());
            ps.setString(2, repairOrder.getLicensePlate());
            ps.setDouble(3, repairOrder.getTotalAmount());
            
            result = ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(null, ps, conn);
        }
        
        return result > 0;
    }

    @Override
    public boolean updateRepairOrder(RepairOrder repairOrder) {
        Connection conn = null;
        PreparedStatement ps = null;
        int result = 0;
        
        try {
            conn = DBUtil.getConnection();
            String sql = "UPDATE repair_orders SET order_id=?, license_plate=?, total_amount=? WHERE id=?";
            ps = conn.prepareStatement(sql);
            ps.setString(1, repairOrder.getOrderId());
            ps.setString(2, repairOrder.getLicensePlate());
            ps.setDouble(3, repairOrder.getTotalAmount());
            ps.setInt(4, repairOrder.getId());
            
            result = ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(null, ps, conn);
        }
        
        return result > 0;
    }

    @Override
    public boolean deleteRepairOrder(int id) {
        Connection conn = null;
        PreparedStatement ps = null;
        int result = 0;
        
        try {
            conn = DBUtil.getConnection();
            String sql = "DELETE FROM repair_orders WHERE id = ?";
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
    public RepairOrder findById(int id) {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        RepairOrder repairOrder = null;
        
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM repair_orders WHERE id = ?";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, id);
            rs = ps.executeQuery();
            
            if (rs.next()) {
                repairOrder = new RepairOrder();
                repairOrder.setId(rs.getInt("id"));
                repairOrder.setOrderId(rs.getString("order_id"));
                repairOrder.setLicensePlate(rs.getString("license_plate"));
                repairOrder.setTotalAmount(rs.getDouble("total_amount"));
                
                java.sql.Timestamp repairTime = rs.getTimestamp("repair_time");
                if (repairTime != null) {
                    repairOrder.setRepairTime(new Date(repairTime.getTime()));
                }
                
                java.sql.Timestamp createdTime = rs.getTimestamp("created_time");
                if (createdTime != null) {
                    repairOrder.setCreatedTime(new Date(createdTime.getTime()));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(rs, ps, conn);
        }
        
        return repairOrder;
    }

    @Override
    public RepairOrder findByOrderId(String orderId) {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        RepairOrder repairOrder = null;
        
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM repair_orders WHERE order_id = ?";
            ps = conn.prepareStatement(sql);
            ps.setString(1, orderId);
            rs = ps.executeQuery();
            
            if (rs.next()) {
                repairOrder = new RepairOrder();
                repairOrder.setId(rs.getInt("id"));
                repairOrder.setOrderId(rs.getString("order_id"));
                repairOrder.setLicensePlate(rs.getString("license_plate"));
                repairOrder.setTotalAmount(rs.getDouble("total_amount"));
                
                java.sql.Timestamp repairTime = rs.getTimestamp("repair_time");
                if (repairTime != null) {
                    repairOrder.setRepairTime(new Date(repairTime.getTime()));
                }
                
                java.sql.Timestamp createdTime = rs.getTimestamp("created_time");
                if (createdTime != null) {
                    repairOrder.setCreatedTime(new Date(createdTime.getTime()));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(rs, ps, conn);
        }
        
        return repairOrder;
    }

    @Override
    public List<RepairOrder> findByLicensePlate(String licensePlate) {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        List<RepairOrder> repairOrders = new ArrayList<>();
        
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM repair_orders WHERE license_plate LIKE ? ORDER BY created_time DESC";
            ps = conn.prepareStatement(sql);
            ps.setString(1, "%" + licensePlate + "%");
            rs = ps.executeQuery();
            
            while (rs.next()) {
                RepairOrder repairOrder = new RepairOrder();
                repairOrder.setId(rs.getInt("id"));
                repairOrder.setOrderId(rs.getString("order_id"));
                repairOrder.setLicensePlate(rs.getString("license_plate"));
                repairOrder.setTotalAmount(rs.getDouble("total_amount"));
                
                java.sql.Timestamp repairTime = rs.getTimestamp("repair_time");
                if (repairTime != null) {
                    repairOrder.setRepairTime(new Date(repairTime.getTime()));
                }
                
                java.sql.Timestamp createdTime = rs.getTimestamp("created_time");
                if (createdTime != null) {
                    repairOrder.setCreatedTime(new Date(createdTime.getTime()));
                }
                
                repairOrders.add(repairOrder);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(rs, ps, conn);
        }
        
        return repairOrders;
    }

    @Override
    public List<RepairOrder> findAll() {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        List<RepairOrder> repairOrders = new ArrayList<>();
        
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM repair_orders ORDER BY created_time DESC";
            ps = conn.prepareStatement(sql);
            rs = ps.executeQuery();
            
            while (rs.next()) {
                RepairOrder repairOrder = new RepairOrder();
                repairOrder.setId(rs.getInt("id"));
                repairOrder.setOrderId(rs.getString("order_id"));
                repairOrder.setLicensePlate(rs.getString("license_plate"));
                repairOrder.setTotalAmount(rs.getDouble("total_amount"));
                
                java.sql.Timestamp repairTime = rs.getTimestamp("repair_time");
                if (repairTime != null) {
                    repairOrder.setRepairTime(new Date(repairTime.getTime()));
                }
                
                java.sql.Timestamp createdTime = rs.getTimestamp("created_time");
                if (createdTime != null) {
                    repairOrder.setCreatedTime(new Date(createdTime.getTime()));
                }
                
                repairOrders.add(repairOrder);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(rs, ps, conn);
        }
        
        return repairOrders;
    }

    @Override
    public List<RepairOrder> findByPage(int offset, int pageSize) {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        List<RepairOrder> repairOrders = new ArrayList<>();
        
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM repair_orders ORDER BY created_time DESC LIMIT ?, ?";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, offset);
            ps.setInt(2, pageSize);
            rs = ps.executeQuery();
            
            while (rs.next()) {
                RepairOrder repairOrder = new RepairOrder();
                repairOrder.setId(rs.getInt("id"));
                repairOrder.setOrderId(rs.getString("order_id"));
                repairOrder.setLicensePlate(rs.getString("license_plate"));
                repairOrder.setTotalAmount(rs.getDouble("total_amount"));
                
                java.sql.Timestamp repairTime = rs.getTimestamp("repair_time");
                if (repairTime != null) {
                    repairOrder.setRepairTime(new Date(repairTime.getTime()));
                }
                
                java.sql.Timestamp createdTime = rs.getTimestamp("created_time");
                if (createdTime != null) {
                    repairOrder.setCreatedTime(new Date(createdTime.getTime()));
                }
                
                repairOrders.add(repairOrder);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(rs, ps, conn);
        }
        
        return repairOrders;
    }

    @Override
    public int getTotalCount() {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        int count = 0;
        
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT COUNT(*) FROM repair_orders";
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
    public List<RepairOrder> findByLicensePlateLike(String licensePlate) {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        List<RepairOrder> repairOrders = new ArrayList<>();
        
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM repair_orders WHERE license_plate LIKE ? ORDER BY created_time DESC";
            ps = conn.prepareStatement(sql);
            ps.setString(1, "%" + licensePlate + "%");
            rs = ps.executeQuery();
            
            while (rs.next()) {
                RepairOrder repairOrder = new RepairOrder();
                repairOrder.setId(rs.getInt("id"));
                repairOrder.setOrderId(rs.getString("order_id"));
                repairOrder.setLicensePlate(rs.getString("license_plate"));
                repairOrder.setTotalAmount(rs.getDouble("total_amount"));
                
                java.sql.Timestamp repairTime = rs.getTimestamp("repair_time");
                if (repairTime != null) {
                    repairOrder.setRepairTime(new Date(repairTime.getTime()));
                }
                
                java.sql.Timestamp createdTime = rs.getTimestamp("created_time");
                if (createdTime != null) {
                    repairOrder.setCreatedTime(new Date(createdTime.getTime()));
                }
                
                repairOrders.add(repairOrder);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(rs, ps, conn);
        }
        
        return repairOrders;
    }
}