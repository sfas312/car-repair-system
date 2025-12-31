package com.carrepair.dao.impl;

import com.carrepair.dao.OrderDetailDAO;
import com.carrepair.entity.OrderDetail;
import com.carrepair.utils.DBUtil;

import java.sql.*;
import java.util.List;

public class OrderDetailDAOImpl implements OrderDetailDAO {

    @Override
    public boolean addOrderDetail(OrderDetail orderDetail) {
        Connection conn = null;
        PreparedStatement ps = null;
        int result = 0;
        
        try {
            conn = DBUtil.getConnection();
            String sql = "INSERT INTO order_details (repair_order_id, part_id, part_name, quantity, unit_price) VALUES (?, ?, ?, ?, ?)";
            ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
            ps.setInt(1, orderDetail.getRepairOrderId());
            ps.setObject(2, orderDetail.getPartId());
            ps.setString(3, orderDetail.getPartName());
            ps.setInt(4, orderDetail.getQuantity());
            ps.setDouble(5, orderDetail.getUnitPrice());
            
            result = ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(null, ps, conn);
        }
        
        return result > 0;
    }

    @Override
    public boolean addOrderDetails(List<OrderDetail> orderDetails) {
        Connection conn = null;
        PreparedStatement ps = null;
        int[] results = null;
        
        try {
            conn = DBUtil.getConnection();
            String sql = "INSERT INTO order_details (repair_order_id, part_id, part_name, quantity, unit_price) VALUES (?, ?, ?, ?, ?)";
            conn.setAutoCommit(false);
            ps = conn.prepareStatement(sql);
            
            for (OrderDetail orderDetail : orderDetails) {
                ps.setInt(1, orderDetail.getRepairOrderId());
                ps.setObject(2, orderDetail.getPartId());
                ps.setString(3, orderDetail.getPartName());
                ps.setInt(4, orderDetail.getQuantity());
                ps.setDouble(5, orderDetail.getUnitPrice());
                ps.addBatch();
            }
            
            results = ps.executeBatch();
            conn.commit();
        } catch (SQLException e) {
            e.printStackTrace();
            try {
                if (conn != null) {
                    conn.rollback();
                }
            } catch (SQLException ex) {
                ex.printStackTrace();
            }
        } finally {
            try {
                if (conn != null) {
                    conn.setAutoCommit(true);
                }
            } catch (SQLException e) {
                e.printStackTrace();
            }
            DBUtil.close(null, ps, conn);
        }
        
        return results != null && results.length > 0;
    }

    @Override
    public boolean updateOrderDetail(OrderDetail orderDetail) {
        Connection conn = null;
        PreparedStatement ps = null;
        int result = 0;
        
        try {
            conn = DBUtil.getConnection();
            String sql = "UPDATE order_details SET repair_order_id=?, part_id=?, part_name=?, quantity=?, unit_price=? WHERE id=?";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, orderDetail.getRepairOrderId());
            ps.setObject(2, orderDetail.getPartId());
            ps.setString(3, orderDetail.getPartName());
            ps.setInt(4, orderDetail.getQuantity());
            ps.setDouble(5, orderDetail.getUnitPrice());
            ps.setInt(6, orderDetail.getId());
            
            result = ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(null, ps, conn);
        }
        
        return result > 0;
    }

    @Override
    public boolean deleteOrderDetail(int id) {
        Connection conn = null;
        PreparedStatement ps = null;
        int result = 0;
        
        try {
            conn = DBUtil.getConnection();
            String sql = "DELETE FROM order_details WHERE id = ?";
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
    public OrderDetail findById(int id) {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        OrderDetail orderDetail = null;
        
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM order_details WHERE id = ?";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, id);
            rs = ps.executeQuery();
            
            if (rs.next()) {
                orderDetail = extractOrderDetailFromResultSet(rs);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(rs, ps, conn);
        }
        
        return orderDetail;
    }

    @Override
    public List<OrderDetail> findByOrderId(int repairOrderId) {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        java.util.List<OrderDetail> orderDetails = new java.util.ArrayList<>();
        
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM order_details WHERE repair_order_id = ? ORDER BY id";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, repairOrderId);
            rs = ps.executeQuery();
            
            while (rs.next()) {
                orderDetails.add(extractOrderDetailFromResultSet(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(rs, ps, conn);
        }
        
        return orderDetails;
    }

    @Override
    public List<OrderDetail> findAll() {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        java.util.List<OrderDetail> orderDetails = new java.util.ArrayList<>();
        
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM order_details ORDER BY id";
            ps = conn.prepareStatement(sql);
            rs = ps.executeQuery();
            
            while (rs.next()) {
                orderDetails.add(extractOrderDetailFromResultSet(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(rs, ps, conn);
        }
        
        return orderDetails;
    }

    @Override
    public boolean deleteByOrderId(int repairOrderId) {
        Connection conn = null;
        PreparedStatement ps = null;
        int result = 0;
        
        try {
            conn = DBUtil.getConnection();
            String sql = "DELETE FROM order_details WHERE repair_order_id = ?";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, repairOrderId);
            
            result = ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(null, ps, conn);
        }
        
        return result > 0;
    }
    
    /**
     * 从ResultSet中提取OrderDetail对象
     */
    private OrderDetail extractOrderDetailFromResultSet(ResultSet rs) throws SQLException {
        OrderDetail orderDetail = new OrderDetail();
        orderDetail.setId(rs.getInt("id"));
        orderDetail.setRepairOrderId(rs.getInt("repair_order_id"));
        
        // 处理part_id（可能为null）
        int partId = rs.getInt("part_id");
        if (!rs.wasNull()) {
            orderDetail.setPartId(partId);
        }
        
        orderDetail.setPartName(rs.getString("part_name"));
        orderDetail.setQuantity(rs.getInt("quantity"));
        orderDetail.setUnitPrice(rs.getDouble("unit_price"));
        orderDetail.setTotalPrice(rs.getDouble("total_price"));
        
        return orderDetail;
    }
}