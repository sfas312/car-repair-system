package com.carrepair.dao.impl;

import com.carrepair.dao.RepairDAO;
import com.carrepair.entity.Repair;
import com.carrepair.utils.DBUtil;

import java.sql.*;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

public class RepairDAOImpl implements RepairDAO {

    @Override
    public boolean addRepair(Repair repair) {
        Connection conn = null;
        PreparedStatement ps = null;
        int result = 0;
        
        try {
            conn = DBUtil.getConnection();
            String sql = "INSERT INTO repairs (license_plate, repair_id, status, fault_description) VALUES (?, ?, ?, ?)";
            ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
            ps.setString(1, repair.getLicensePlate());
            ps.setString(2, repair.getRepairId());
            ps.setString(3, repair.getStatus());
            ps.setString(4, repair.getFaultDescription());
            
            result = ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(null, ps, conn);
        }
        
        return result > 0;
    }

    @Override
    public boolean updateRepair(Repair repair) {
        Connection conn = null;
        PreparedStatement ps = null;
        int result = 0;
        
        try {
            conn = DBUtil.getConnection();
            String sql = "UPDATE repairs SET license_plate=?, repair_id=?, status=?, fault_description=?, updated_time=NOW() WHERE id=?";
            ps = conn.prepareStatement(sql);
            ps.setString(1, repair.getLicensePlate());
            ps.setString(2, repair.getRepairId());
            ps.setString(3, repair.getStatus());
            ps.setString(4, repair.getFaultDescription());
            ps.setInt(5, repair.getId());
            
            result = ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(null, ps, conn);
        }
        
        return result > 0;
    }

    @Override
    public boolean deleteRepair(int id) {
        Connection conn = null;
        PreparedStatement ps = null;
        int result = 0;
        
        try {
            conn = DBUtil.getConnection();
            String sql = "DELETE FROM repairs WHERE id = ?";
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
    public Repair findById(int id) {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        Repair repair = null;
        
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM repairs WHERE id = ?";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, id);
            rs = ps.executeQuery();
            
            if (rs.next()) {
                repair = new Repair();
                repair.setId(rs.getInt("id"));
                repair.setLicensePlate(rs.getString("license_plate"));
                repair.setRepairId(rs.getString("repair_id"));
                repair.setStatus(rs.getString("status"));
                repair.setFaultDescription(rs.getString("fault_description"));
                
                java.sql.Timestamp createdTime = rs.getTimestamp("created_time");
                if (createdTime != null) {
                    repair.setCreatedTime(new Date(createdTime.getTime()));
                }
                
                java.sql.Timestamp updatedTime = rs.getTimestamp("updated_time");
                if (updatedTime != null) {
                    repair.setUpdatedTime(new Date(updatedTime.getTime()));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(rs, ps, conn);
        }
        
        return repair;
    }

    @Override
    public List<Repair> findByLicensePlate(String licensePlate) {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        List<Repair> repairs = new ArrayList<>();
        
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM repairs WHERE license_plate LIKE ? ORDER BY created_time DESC";
            ps = conn.prepareStatement(sql);
            ps.setString(1, "%" + licensePlate + "%");
            rs = ps.executeQuery();
            
            while (rs.next()) {
                Repair repair = new Repair();
                repair.setId(rs.getInt("id"));
                repair.setLicensePlate(rs.getString("license_plate"));
                repair.setRepairId(rs.getString("repair_id"));
                repair.setStatus(rs.getString("status"));
                repair.setFaultDescription(rs.getString("fault_description"));
                
                java.sql.Timestamp createdTime = rs.getTimestamp("created_time");
                if (createdTime != null) {
                    repair.setCreatedTime(new Date(createdTime.getTime()));
                }
                
                java.sql.Timestamp updatedTime = rs.getTimestamp("updated_time");
                if (updatedTime != null) {
                    repair.setUpdatedTime(new Date(updatedTime.getTime()));
                }
                
                repairs.add(repair);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(rs, ps, conn);
        }
        
        return repairs;
    }

    @Override
    public Repair findByRepairId(String repairId) {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        Repair repair = null;
        
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM repairs WHERE repair_id = ?";
            ps = conn.prepareStatement(sql);
            ps.setString(1, repairId);
            rs = ps.executeQuery();
            
            if (rs.next()) {
                repair = new Repair();
                repair.setId(rs.getInt("id"));
                repair.setLicensePlate(rs.getString("license_plate"));
                repair.setRepairId(rs.getString("repair_id"));
                repair.setStatus(rs.getString("status"));
                repair.setFaultDescription(rs.getString("fault_description"));
                
                java.sql.Timestamp createdTime = rs.getTimestamp("created_time");
                if (createdTime != null) {
                    repair.setCreatedTime(new Date(createdTime.getTime()));
                }
                
                java.sql.Timestamp updatedTime = rs.getTimestamp("updated_time");
                if (updatedTime != null) {
                    repair.setUpdatedTime(new Date(updatedTime.getTime()));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(rs, ps, conn);
        }
        
        return repair;
    }

    @Override
    public List<Repair> findAll() {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        List<Repair> repairs = new ArrayList<>();
        
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM repairs ORDER BY created_time DESC";
            ps = conn.prepareStatement(sql);
            rs = ps.executeQuery();
            
            while (rs.next()) {
                Repair repair = new Repair();
                repair.setId(rs.getInt("id"));
                repair.setLicensePlate(rs.getString("license_plate"));
                repair.setRepairId(rs.getString("repair_id"));
                repair.setStatus(rs.getString("status"));
                repair.setFaultDescription(rs.getString("fault_description"));
                
                java.sql.Timestamp createdTime = rs.getTimestamp("created_time");
                if (createdTime != null) {
                    repair.setCreatedTime(new Date(createdTime.getTime()));
                }
                
                java.sql.Timestamp updatedTime = rs.getTimestamp("updated_time");
                if (updatedTime != null) {
                    repair.setUpdatedTime(new Date(updatedTime.getTime()));
                }
                
                repairs.add(repair);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(rs, ps, conn);
        }
        
        return repairs;
    }

    @Override
    public List<Repair> findByPage(int offset, int pageSize) {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        List<Repair> repairs = new ArrayList<>();
        
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM repairs ORDER BY created_time DESC LIMIT ?, ?";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, offset);
            ps.setInt(2, pageSize);
            rs = ps.executeQuery();
            
            while (rs.next()) {
                Repair repair = new Repair();
                repair.setId(rs.getInt("id"));
                repair.setLicensePlate(rs.getString("license_plate"));
                repair.setRepairId(rs.getString("repair_id"));
                repair.setStatus(rs.getString("status"));
                repair.setFaultDescription(rs.getString("fault_description"));
                
                java.sql.Timestamp createdTime = rs.getTimestamp("created_time");
                if (createdTime != null) {
                    repair.setCreatedTime(new Date(createdTime.getTime()));
                }
                
                java.sql.Timestamp updatedTime = rs.getTimestamp("updated_time");
                if (updatedTime != null) {
                    repair.setUpdatedTime(new Date(updatedTime.getTime()));
                }
                
                repairs.add(repair);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(rs, ps, conn);
        }
        
        return repairs;
    }

    @Override
    public List<Repair> findByStatus(String status) {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        List<Repair> repairs = new ArrayList<>();
        
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM repairs WHERE status = ? ORDER BY created_time DESC";
            ps = conn.prepareStatement(sql);
            ps.setString(1, status);
            rs = ps.executeQuery();
            
            while (rs.next()) {
                Repair repair = new Repair();
                repair.setId(rs.getInt("id"));
                repair.setLicensePlate(rs.getString("license_plate"));
                repair.setRepairId(rs.getString("repair_id"));
                repair.setStatus(rs.getString("status"));
                repair.setFaultDescription(rs.getString("fault_description"));
                
                java.sql.Timestamp createdTime = rs.getTimestamp("created_time");
                if (createdTime != null) {
                    repair.setCreatedTime(new Date(createdTime.getTime()));
                }
                
                java.sql.Timestamp updatedTime = rs.getTimestamp("updated_time");
                if (updatedTime != null) {
                    repair.setUpdatedTime(new Date(updatedTime.getTime()));
                }
                
                repairs.add(repair);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(rs, ps, conn);
        }
        
        return repairs;
    }

    @Override
    public int getTotalCount() {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        int count = 0;
        
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT COUNT(*) FROM repairs";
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
    public List<Repair> findByLicensePlateAndStatus(String licensePlate, String status) {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        List<Repair> repairs = new ArrayList<>();
        
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM repairs WHERE license_plate LIKE ? AND status = ? ORDER BY created_time DESC";
            ps = conn.prepareStatement(sql);
            ps.setString(1, "%" + licensePlate + "%");
            ps.setString(2, status);
            rs = ps.executeQuery();
            
            while (rs.next()) {
                Repair repair = new Repair();
                repair.setId(rs.getInt("id"));
                repair.setLicensePlate(rs.getString("license_plate"));
                repair.setRepairId(rs.getString("repair_id"));
                repair.setStatus(rs.getString("status"));
                repair.setFaultDescription(rs.getString("fault_description"));
                
                java.sql.Timestamp createdTime = rs.getTimestamp("created_time");
                if (createdTime != null) {
                    repair.setCreatedTime(new Date(createdTime.getTime()));
                }
                
                java.sql.Timestamp updatedTime = rs.getTimestamp("updated_time");
                if (updatedTime != null) {
                    repair.setUpdatedTime(new Date(updatedTime.getTime()));
                }
                
                repairs.add(repair);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(rs, ps, conn);
        }
        
        return repairs;
    }
}