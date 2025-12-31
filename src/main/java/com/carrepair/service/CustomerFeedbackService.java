package com.carrepair.service;

import com.carrepair.entity.CustomerFeedback;

import java.util.List;

public interface CustomerFeedbackService {
    // 添加客户反馈
    boolean addFeedback(CustomerFeedback feedback);
    
    // 更新客户反馈
    boolean updateFeedback(CustomerFeedback feedback);
    
    // 删除客户反馈
    boolean deleteFeedback(int id);
    
    // 根据ID查找客户反馈
    CustomerFeedback findById(int id);
    
    // 根据客户ID查找客户反馈
    List<CustomerFeedback> findByCustomerId(int customerId);
    
    // 查找所有客户反馈
    List<CustomerFeedback> findAll();
    
    // 分页查找客户反馈
    List<CustomerFeedback> findByPage(int page, int pageSize);
    
    // 获取客户反馈总数
    int getTotalCount();
    
    // 根据满意度评分查找反馈
    List<CustomerFeedback> findBySatisfactionScore(int score);
    
    // 获取平均满意度评分
    double getAverageSatisfactionScore();
    
    // 根据客户ID获取反馈总数
    int getCountByCustomerId(int customerId);
    
    // 根据客户ID获取平均满意度评分
    double getAverageSatisfactionScoreByCustomerId(int customerId);
}