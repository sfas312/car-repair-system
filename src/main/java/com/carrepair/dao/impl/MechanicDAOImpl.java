package com.carrepair.dao.impl;

import com.carrepair.dao.MechanicDAO;
import com.carrepair.entity.Mechanic;
import com.carrepair.utils.DBUtil;

import java.sql.*;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

public class MechanicDAOImpl implements MechanicDAO {

    @Override
    public boolean addMechanic(Mechanic mechanic) {
        Connection conn = null;
        PreparedStatement ps = null;
        int result = 0;
        
        try {
            conn = DBUtil.getConnection();
            String sql = "INSERT INTO mechanics (employee_id, name, gender, id_card, experience_years, phone) VALUES (?, ?, ?, ?, ?, ?)";
            ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
            ps.setString(1, mechanic.getEmployeeId());
            ps.setString(2, mechanic.getName());
            ps.setString(3, mechanic.getGender());
            ps.setString(4, mechanic.getIdCard());
            ps.setInt(5, mechanic.getExperienceYears());
            ps.setString(6, mechanic.getPhone());
            
            result = ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(null, ps, conn);
        }
        
        return result > 0;
    }

    @Override
    public boolean updateMechanic(Mechanic mechanic) {
        Connection conn = null;
        PreparedStatement ps = null;
        int result = 0;
        
        try {
            conn = DBUtil.getConnection();
            String sql = "UPDATE mechanics SET employee_id=?, name=?, gender=?, id_card=?, experience_years=?, phone=? WHERE id=?";
            ps = conn.prepareStatement(sql);
            ps.setString(1, mechanic.getEmployeeId());
            ps.setString(2, mechanic.getName());
            ps.setString(3, mechanic.getGender());
            ps.setString(4, mechanic.getIdCard());
            ps.setInt(5, mechanic.getExperienceYears());
            ps.setString(6, mechanic.getPhone());
            ps.setInt(7, mechanic.getId());
            
            result = ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(null, ps, conn);
        }
        
        return result > 0;
    }

    @Override
    public boolean deleteMechanic(int id) {
        Connection conn = null;
        PreparedStatement ps = null;
        int result = 0;
        
        try {
            conn = DBUtil.getConnection();
            String sql = "DELETE FROM mechanics WHERE id = ?";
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
    public Mechanic findById(int id) {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        Mechanic mechanic = null;
        
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM mechanics WHERE id = ?";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, id);
            rs = ps.executeQuery();
            
            if (rs.next()) {
                mechanic = new Mechanic();
                mechanic.setId(rs.getInt("id"));
                mechanic.setEmployeeId(rs.getString("employee_id"));
                mechanic.setName(rs.getString("name"));
                mechanic.setGender(rs.getString("gender"));
                mechanic.setIdCard(rs.getString("id_card"));
                mechanic.setExperienceYears(rs.getInt("experience_years"));
                mechanic.setPhone(rs.getString("phone"));
                
                java.sql.Timestamp timestamp = rs.getTimestamp("created_time");
                if (timestamp != null) {
                    mechanic.setCreatedTime(new Date(timestamp.getTime()));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(rs, ps, conn);
        }
        
        return mechanic;
    }

    @Override
    public Mechanic findByEmployeeId(String employeeId) {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        Mechanic mechanic = null;
        
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM mechanics WHERE employee_id = ?";
            ps = conn.prepareStatement(sql);
            ps.setString(1, employeeId);
            rs = ps.executeQuery();
            
            if (rs.next()) {
                mechanic = new Mechanic();
                mechanic.setId(rs.getInt("id"));
                mechanic.setEmployeeId(rs.getString("employee_id"));
                mechanic.setName(rs.getString("name"));
                mechanic.setGender(rs.getString("gender"));
                mechanic.setIdCard(rs.getString("id_card"));
                mechanic.setExperienceYears(rs.getInt("experience_years"));
                mechanic.setPhone(rs.getString("phone"));
                
                java.sql.Timestamp timestamp = rs.getTimestamp("created_time");
                if (timestamp != null) {
                    mechanic.setCreatedTime(new Date(timestamp.getTime()));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(rs, ps, conn);
        }
        
        return mechanic;
    }

    @Override
    public Mechanic findByIdCard(String idCard) {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        Mechanic mechanic = null;
        
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM mechanics WHERE id_card = ?";
            ps = conn.prepareStatement(sql);
            ps.setString(1, idCard);
            rs = ps.executeQuery();
            
            if (rs.next()) {
                mechanic = new Mechanic();
                mechanic.setId(rs.getInt("id"));
                mechanic.setEmployeeId(rs.getString("employee_id"));
                mechanic.setName(rs.getString("name"));
                mechanic.setGender(rs.getString("gender"));
                mechanic.setIdCard(rs.getString("id_card"));
                mechanic.setExperienceYears(rs.getInt("experience_years"));
                mechanic.setPhone(rs.getString("phone"));
                
                java.sql.Timestamp timestamp = rs.getTimestamp("created_time");
                if (timestamp != null) {
                    mechanic.setCreatedTime(new Date(timestamp.getTime()));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(rs, ps, conn);
        }
        
        return mechanic;
    }

    @Override
    public List<Mechanic> findAll() {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        List<Mechanic> mechanics = new ArrayList<>();
        
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM mechanics ORDER BY created_time DESC";
            ps = conn.prepareStatement(sql);
            rs = ps.executeQuery();
            
            while (rs.next()) {
                Mechanic mechanic = new Mechanic();
                mechanic.setId(rs.getInt("id"));
                mechanic.setEmployeeId(rs.getString("employee_id"));
                mechanic.setName(rs.getString("name"));
                mechanic.setGender(rs.getString("gender"));
                mechanic.setIdCard(rs.getString("id_card"));
                mechanic.setExperienceYears(rs.getInt("experience_years"));
                mechanic.setPhone(rs.getString("phone"));
                
                java.sql.Timestamp timestamp = rs.getTimestamp("created_time");
                if (timestamp != null) {
                    mechanic.setCreatedTime(new Date(timestamp.getTime()));
                }
                
                mechanics.add(mechanic);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(rs, ps, conn);
        }
        
        return mechanics;
    }

    @Override
    public List<Mechanic> findByPage(int offset, int pageSize) {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        List<Mechanic> mechanics = new ArrayList<>();
        
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM mechanics ORDER BY created_time DESC LIMIT ?, ?";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, offset);
            ps.setInt(2, pageSize);
            rs = ps.executeQuery();
            
            while (rs.next()) {
                Mechanic mechanic = new Mechanic();
                mechanic.setId(rs.getInt("id"));
                mechanic.setEmployeeId(rs.getString("employee_id"));
                mechanic.setName(rs.getString("name"));
                mechanic.setGender(rs.getString("gender"));
                mechanic.setIdCard(rs.getString("id_card"));
                mechanic.setExperienceYears(rs.getInt("experience_years"));
                mechanic.setPhone(rs.getString("phone"));
                
                java.sql.Timestamp timestamp = rs.getTimestamp("created_time");
                if (timestamp != null) {
                    mechanic.setCreatedTime(new Date(timestamp.getTime()));
                }
                
                mechanics.add(mechanic);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(rs, ps, conn);
        }
        
        return mechanics;
    }

    @Override
    public int getTotalCount() {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        int count = 0;
        
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT COUNT(*) FROM mechanics";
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
    public List<Mechanic> findByName(String name) {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        List<Mechanic> mechanics = new ArrayList<>();
        
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM mechanics WHERE name LIKE ? ORDER BY created_time DESC";
            ps = conn.prepareStatement(sql);
            ps.setString(1, "%" + name + "%");
            rs = ps.executeQuery();
            
            while (rs.next()) {
                Mechanic mechanic = new Mechanic();
                mechanic.setId(rs.getInt("id"));
                mechanic.setEmployeeId(rs.getString("employee_id"));
                mechanic.setName(rs.getString("name"));
                mechanic.setGender(rs.getString("gender"));
                mechanic.setIdCard(rs.getString("id_card"));
                mechanic.setExperienceYears(rs.getInt("experience_years"));
                mechanic.setPhone(rs.getString("phone"));
                
                java.sql.Timestamp timestamp = rs.getTimestamp("created_time");
                if (timestamp != null) {
                    mechanic.setCreatedTime(new Date(timestamp.getTime()));
                }
                
                mechanics.add(mechanic);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(rs, ps, conn);
        }
        
        return mechanics;
    }
}