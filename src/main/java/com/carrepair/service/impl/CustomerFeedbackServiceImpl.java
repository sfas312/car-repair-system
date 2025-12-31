package com.carrepair.service.impl;

import com.carrepair.dao.CustomerFeedbackDAO;
import com.carrepair.dao.impl.CustomerFeedbackDAOImpl;
import com.carrepair.entity.CustomerFeedback;
import com.carrepair.service.CustomerFeedbackService;

import java.util.List;

public class CustomerFeedbackServiceImpl implements CustomerFeedbackService {
    private CustomerFeedbackDAO customerFeedbackDAO = new CustomerFeedbackDAOImpl();

    @Override
    public boolean addFeedback(CustomerFeedback feedback) {
        return customerFeedbackDAO.addFeedback(feedback);
    }

    @Override
    public boolean updateFeedback(CustomerFeedback feedback) {
        return customerFeedbackDAO.updateFeedback(feedback);
    }

    @Override
    public boolean deleteFeedback(int id) {
        return customerFeedbackDAO.deleteFeedback(id);
    }

    @Override
    public CustomerFeedback findById(int id) {
        return customerFeedbackDAO.findById(id);
    }

    @Override
    public List<CustomerFeedback> findByCustomerId(int customerId) {
        return customerFeedbackDAO.findByCustomerId(customerId);
    }

    @Override
    public List<CustomerFeedback> findAll() {
        return customerFeedbackDAO.findAll();
    }

    @Override
    public List<CustomerFeedback> findByPage(int page, int pageSize) {
        int offset = (page - 1) * pageSize;
        return customerFeedbackDAO.findByPage(offset, pageSize);
    }

    @Override
    public int getTotalCount() {
        return customerFeedbackDAO.getTotalCount();
    }

    @Override
    public List<CustomerFeedback> findBySatisfactionScore(int score) {
        return customerFeedbackDAO.findBySatisfactionScore(score);
    }

    @Override
    public double getAverageSatisfactionScore() {
        return customerFeedbackDAO.getAverageSatisfactionScore();
    }
    
    @Override
    public int getCountByCustomerId(int customerId) {
        return customerFeedbackDAO.getCountByCustomerId(customerId);
    }
    
    @Override
    public double getAverageSatisfactionScoreByCustomerId(int customerId) {
        return customerFeedbackDAO.getAverageSatisfactionScoreByCustomerId(customerId);
    }
}