package com.carrepair.dao.impl;

import com.carrepair.dao.PartsInventoryDAO;
import com.carrepair.entity.PartsInventory;
import com.carrepair.utils.DBUtil;

import java.sql.*;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

public class PartsInventoryDAOImpl implements PartsInventoryDAO {

    @Override
    public boolean addPart(PartsInventory part) {
        Connection conn = null;
        PreparedStatement ps = null;
        int result = 0;
        
        try {
            conn = DBUtil.getConnection();
            String sql = "INSERT INTO parts_inventory (part_number, part_name, remaining_quantity, category, description) VALUES (?, ?, ?, ?, ?)";
            ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
            ps.setString(1, part.getPartNumber());
            ps.setString(2, part.getPartName());
            ps.setInt(3, part.getRemainingQuantity());
            ps.setString(4, part.getCategory());
            ps.setString(5, part.getDescription());
            
            result = ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(null, ps, conn);
        }
        
        return result > 0;
    }

    @Override
    public boolean updatePart(PartsInventory part) {
        Connection conn = null;
        PreparedStatement ps = null;
        int result = 0;
        
        try {
            conn = DBUtil.getConnection();
            String sql = "UPDATE parts_inventory SET part_number=?, part_name=?, remaining_quantity=?, category=?, description=? WHERE id=?";
            ps = conn.prepareStatement(sql);
            ps.setString(1, part.getPartNumber());
            ps.setString(2, part.getPartName());
            ps.setInt(3, part.getRemainingQuantity());
            ps.setString(4, part.getCategory());
            ps.setString(5, part.getDescription());
            ps.setInt(6, part.getId());
            
            result = ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(null, ps, conn);
        }
        
        return result > 0;
    }

    @Override
    public boolean deletePart(int id) {
        Connection conn = null;
        PreparedStatement ps = null;
        int result = 0;
        
        try {
            conn = DBUtil.getConnection();
            String sql = "DELETE FROM parts_inventory WHERE id = ?";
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
    public PartsInventory findById(int id) {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        PartsInventory part = null;
        
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM parts_inventory WHERE id = ?";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, id);
            rs = ps.executeQuery();
            
            if (rs.next()) {
                part = new PartsInventory();
                part.setId(rs.getInt("id"));
                part.setPartNumber(rs.getString("part_number"));
                part.setPartName(rs.getString("part_name"));
                part.setRemainingQuantity(rs.getInt("remaining_quantity"));
                part.setCategory(rs.getString("category"));
                part.setDescription(rs.getString("description"));
                
                java.sql.Timestamp timestamp = rs.getTimestamp("created_time");
                if (timestamp != null) {
                    part.setCreatedTime(new Date(timestamp.getTime()));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(rs, ps, conn);
        }
        
        return part;
    }

    @Override
    public PartsInventory findByPartNumber(String partNumber) {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        PartsInventory part = null;
        
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM parts_inventory WHERE part_number = ?";
            ps = conn.prepareStatement(sql);
            ps.setString(1, partNumber);
            rs = ps.executeQuery();
            
            if (rs.next()) {
                part = new PartsInventory();
                part.setId(rs.getInt("id"));
                part.setPartNumber(rs.getString("part_number"));
                part.setPartName(rs.getString("part_name"));
                part.setRemainingQuantity(rs.getInt("remaining_quantity"));
                part.setCategory(rs.getString("category"));
                part.setDescription(rs.getString("description"));
                
                java.sql.Timestamp timestamp = rs.getTimestamp("created_time");
                if (timestamp != null) {
                    part.setCreatedTime(new Date(timestamp.getTime()));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(rs, ps, conn);
        }
        
        return part;
    }

    @Override
    public List<PartsInventory> findByPartName(String partName) {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        List<PartsInventory> parts = new ArrayList<>();
        
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM parts_inventory WHERE part_name LIKE ? ORDER BY created_time DESC";
            ps = conn.prepareStatement(sql);
            ps.setString(1, "%" + partName + "%");
            rs = ps.executeQuery();
            
            while (rs.next()) {
                PartsInventory part = new PartsInventory();
                part.setId(rs.getInt("id"));
                part.setPartNumber(rs.getString("part_number"));
                part.setPartName(rs.getString("part_name"));
                part.setRemainingQuantity(rs.getInt("remaining_quantity"));
                part.setCategory(rs.getString("category"));
                part.setDescription(rs.getString("description"));
                
                java.sql.Timestamp timestamp = rs.getTimestamp("created_time");
                if (timestamp != null) {
                    part.setCreatedTime(new Date(timestamp.getTime()));
                }
                
                parts.add(part);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(rs, ps, conn);
        }
        
        return parts;
    }

    @Override
    public List<PartsInventory> findAll() {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        List<PartsInventory> parts = new ArrayList<>();
        
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM parts_inventory ORDER BY created_time DESC";
            ps = conn.prepareStatement(sql);
            rs = ps.executeQuery();
            
            while (rs.next()) {
                PartsInventory part = new PartsInventory();
                part.setId(rs.getInt("id"));
                part.setPartNumber(rs.getString("part_number"));
                part.setPartName(rs.getString("part_name"));
                part.setRemainingQuantity(rs.getInt("remaining_quantity"));
                part.setCategory(rs.getString("category"));
                part.setDescription(rs.getString("description"));
                
                java.sql.Timestamp timestamp = rs.getTimestamp("created_time");
                if (timestamp != null) {
                    part.setCreatedTime(new Date(timestamp.getTime()));
                }
                
                parts.add(part);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(rs, ps, conn);
        }
        
        return parts;
    }

    @Override
    public List<PartsInventory> findByPage(int offset, int pageSize) {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        List<PartsInventory> parts = new ArrayList<>();
        
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM parts_inventory ORDER BY created_time DESC LIMIT ?, ?";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, offset);
            ps.setInt(2, pageSize);
            rs = ps.executeQuery();
            
            while (rs.next()) {
                PartsInventory part = new PartsInventory();
                part.setId(rs.getInt("id"));
                part.setPartNumber(rs.getString("part_number"));
                part.setPartName(rs.getString("part_name"));
                part.setRemainingQuantity(rs.getInt("remaining_quantity"));
                part.setCategory(rs.getString("category"));
                part.setDescription(rs.getString("description"));
                
                java.sql.Timestamp timestamp = rs.getTimestamp("created_time");
                if (timestamp != null) {
                    part.setCreatedTime(new Date(timestamp.getTime()));
                }
                
                parts.add(part);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(rs, ps, conn);
        }
        
        return parts;
    }

    @Override
    public int getTotalCount() {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        int count = 0;
        
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT COUNT(*) FROM parts_inventory";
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
    public List<PartsInventory> findByCategory(String category) {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        List<PartsInventory> parts = new ArrayList<>();
        
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM parts_inventory WHERE category LIKE ? ORDER BY created_time DESC";
            ps = conn.prepareStatement(sql);
            ps.setString(1, "%" + category + "%");
            rs = ps.executeQuery();
            
            while (rs.next()) {
                PartsInventory part = new PartsInventory();
                part.setId(rs.getInt("id"));
                part.setPartNumber(rs.getString("part_number"));
                part.setPartName(rs.getString("part_name"));
                part.setRemainingQuantity(rs.getInt("remaining_quantity"));
                part.setCategory(rs.getString("category"));
                part.setDescription(rs.getString("description"));
                
                java.sql.Timestamp timestamp = rs.getTimestamp("created_time");
                if (timestamp != null) {
                    part.setCreatedTime(new Date(timestamp.getTime()));
                }
                
                parts.add(part);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(rs, ps, conn);
        }
        
        return parts;
    }

    @Override
    public boolean updateQuantity(int id, int quantity) {
        Connection conn = null;
        PreparedStatement ps = null;
        int result = 0;
        
        try {
            conn = DBUtil.getConnection();
            String sql = "UPDATE parts_inventory SET remaining_quantity=? WHERE id=?";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, quantity);
            ps.setInt(2, id);
            
            result = ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(null, ps, conn);
        }
        
        return result > 0;
    }
}