package com.carrepair.dao.impl;

import com.carrepair.dao.CustomerFeedbackDAO;
import com.carrepair.entity.CustomerFeedback;
import com.carrepair.utils.DBUtil;

import java.sql.*;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

public class CustomerFeedbackDAOImpl implements CustomerFeedbackDAO {

    @Override
    public boolean addFeedback(CustomerFeedback feedback) {
        Connection conn = null;
        PreparedStatement ps = null;
        int result = 0;
        
        try {
            conn = DBUtil.getConnection();
            String sql = "INSERT INTO customer_feedback (customer_id, message, satisfaction_score) VALUES (?, ?, ?)";
            ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
            ps.setInt(1, feedback.getCustomerId());
            ps.setString(2, feedback.getMessage());
            ps.setInt(3, feedback.getSatisfactionScore());
            
            result = ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(null, ps, conn);
        }
        
        return result > 0;
    }

    @Override
    public boolean updateFeedback(CustomerFeedback feedback) {
        Connection conn = null;
        PreparedStatement ps = null;
        int result = 0;
        
        try {
            conn = DBUtil.getConnection();
            String sql = "UPDATE customer_feedback SET customer_id=?, message=?, satisfaction_score=? WHERE id=?";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, feedback.getCustomerId());
            ps.setString(2, feedback.getMessage());
            ps.setInt(3, feedback.getSatisfactionScore());
            ps.setInt(4, feedback.getId());
            
            result = ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(null, ps, conn);
        }
        
        return result > 0;
    }

    @Override
    public boolean deleteFeedback(int id) {
        Connection conn = null;
        PreparedStatement ps = null;
        int result = 0;
        
        try {
            conn = DBUtil.getConnection();
            String sql = "DELETE FROM customer_feedback WHERE id = ?";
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
    public CustomerFeedback findById(int id) {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        CustomerFeedback feedback = null;
        
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM customer_feedback WHERE id = ?";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, id);
            rs = ps.executeQuery();
            
            if (rs.next()) {
                feedback = new CustomerFeedback();
                feedback.setId(rs.getInt("id"));
                feedback.setCustomerId(rs.getInt("customer_id"));
                feedback.setMessage(rs.getString("message"));
                feedback.setSatisfactionScore(rs.getInt("satisfaction_score"));
                
                java.sql.Timestamp timestamp = rs.getTimestamp("created_time");
                if (timestamp != null) {
                    feedback.setCreatedTime(new Date(timestamp.getTime()));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(rs, ps, conn);
        }
        
        return feedback;
    }

    @Override
    public List<CustomerFeedback> findByCustomerId(int customerId) {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        List<CustomerFeedback> feedbacks = new ArrayList<>();
        
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM customer_feedback WHERE customer_id = ? ORDER BY created_time DESC";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, customerId);
            rs = ps.executeQuery();
            
            while (rs.next()) {
                CustomerFeedback feedback = new CustomerFeedback();
                feedback.setId(rs.getInt("id"));
                feedback.setCustomerId(rs.getInt("customer_id"));
                feedback.setMessage(rs.getString("message"));
                feedback.setSatisfactionScore(rs.getInt("satisfaction_score"));
                
                java.sql.Timestamp timestamp = rs.getTimestamp("created_time");
                if (timestamp != null) {
                    feedback.setCreatedTime(new Date(timestamp.getTime()));
                }
                
                feedbacks.add(feedback);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(rs, ps, conn);
        }
        
        return feedbacks;
    }

    @Override
    public List<CustomerFeedback> findAll() {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        List<CustomerFeedback> feedbacks = new ArrayList<>();
        
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM customer_feedback ORDER BY created_time DESC";
            ps = conn.prepareStatement(sql);
            rs = ps.executeQuery();
            
            while (rs.next()) {
                CustomerFeedback feedback = new CustomerFeedback();
                feedback.setId(rs.getInt("id"));
                feedback.setCustomerId(rs.getInt("customer_id"));
                feedback.setMessage(rs.getString("message"));
                feedback.setSatisfactionScore(rs.getInt("satisfaction_score"));
                
                java.sql.Timestamp timestamp = rs.getTimestamp("created_time");
                if (timestamp != null) {
                    feedback.setCreatedTime(new Date(timestamp.getTime()));
                }
                
                feedbacks.add(feedback);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(rs, ps, conn);
        }
        
        return feedbacks;
    }

    @Override
    public List<CustomerFeedback> findByPage(int offset, int pageSize) {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        List<CustomerFeedback> feedbacks = new ArrayList<>();
        
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM customer_feedback ORDER BY created_time DESC LIMIT ?, ?";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, offset);
            ps.setInt(2, pageSize);
            rs = ps.executeQuery();
            
            while (rs.next()) {
                CustomerFeedback feedback = new CustomerFeedback();
                feedback.setId(rs.getInt("id"));
                feedback.setCustomerId(rs.getInt("customer_id"));
                feedback.setMessage(rs.getString("message"));
                feedback.setSatisfactionScore(rs.getInt("satisfaction_score"));
                
                java.sql.Timestamp timestamp = rs.getTimestamp("created_time");
                if (timestamp != null) {
                    feedback.setCreatedTime(new Date(timestamp.getTime()));
                }
                
                feedbacks.add(feedback);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(rs, ps, conn);
        }
        
        return feedbacks;
    }

    @Override
    public int getTotalCount() {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        int count = 0;
        
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT COUNT(*) FROM customer_feedback";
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
    public List<CustomerFeedback> findBySatisfactionScore(int score) {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        List<CustomerFeedback> feedbacks = new ArrayList<>();
        
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM customer_feedback WHERE satisfaction_score = ? ORDER BY created_time DESC";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, score);
            rs = ps.executeQuery();
            
            while (rs.next()) {
                CustomerFeedback feedback = new CustomerFeedback();
                feedback.setId(rs.getInt("id"));
                feedback.setCustomerId(rs.getInt("customer_id"));
                feedback.setMessage(rs.getString("message"));
                feedback.setSatisfactionScore(rs.getInt("satisfaction_score"));
                
                java.sql.Timestamp timestamp = rs.getTimestamp("created_time");
                if (timestamp != null) {
                    feedback.setCreatedTime(new Date(timestamp.getTime()));
                }
                
                feedbacks.add(feedback);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(rs, ps, conn);
        }
        
        return feedbacks;
    }

    @Override
    public double getAverageSatisfactionScore() {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        double average = 0.0;
        
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT AVG(satisfaction_score) as avg_score FROM customer_feedback";
            ps = conn.prepareStatement(sql);
            rs = ps.executeQuery();
            
            if (rs.next()) {
                average = rs.getDouble("avg_score");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(rs, ps, conn);
        }
        
        return average;
    }
    
    @Override
    public int getCountByCustomerId(int customerId) {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        int count = 0;
        
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT COUNT(*) FROM customer_feedback WHERE customer_id = ?";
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
    
    @Override
    public double getAverageSatisfactionScoreByCustomerId(int customerId) {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        double average = 0.0;
        
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT AVG(satisfaction_score) as avg_score FROM customer_feedback WHERE customer_id = ?";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, customerId);
            rs = ps.executeQuery();
            
            if (rs.next()) {
                average = rs.getDouble("avg_score");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(rs, ps, conn);
        }
        
        return average;
    }
}