package com.carrepair.service.impl;

import com.carrepair.dao.CustomerDAO;
import com.carrepair.dao.UserDAO;
import com.carrepair.dao.impl.CustomerDAOImpl;
import com.carrepair.dao.impl.UserDAOImpl;
import com.carrepair.entity.Customer;
import com.carrepair.entity.User;
import com.carrepair.service.CustomerService;

import java.util.List;

public class CustomerServiceImpl implements CustomerService {
    private CustomerDAO customerDAO = new CustomerDAOImpl();
    private UserDAO userDAO = new UserDAOImpl();

    @Override
    public boolean addCustomer(Customer customer) {
        // 检查身份证号是否已存在
        Customer existingCustomer = customerDAO.findByIdCard(customer.getIdCard());
        if (existingCustomer != null) {
            return false; // 身份证号已存在
        }
        
        // 先创建用户账号（使用身份证号作为用户名，默认密码为身份证后6位）
        User user = new User();
        user.setUsername(customer.getIdCard());
        // 使用身份证后6位作为默认密码
        String defaultPassword = customer.getIdCard().length() >= 6 
            ? customer.getIdCard().substring(customer.getIdCard().length() - 6) 
            : customer.getIdCard();
        user.setPassword(defaultPassword);
        user.setRole("customer");
        
        boolean userCreated = userDAO.addUser(user);
        if (!userCreated) {
            return false; // 用户账号创建失败
        }
        
        // 获取新创建的用户ID
        User createdUser = userDAO.findByUsername(customer.getIdCard());
        if (createdUser != null) {
            customer.setUserId(createdUser.getId());
        }
        
        // 再创建客户信息
        return customerDAO.addCustomer(customer);
    }

    @Override
    public boolean updateCustomer(Customer customer) {
        return customerDAO.updateCustomer(customer);
    }

    @Override
    public boolean deleteCustomer(int id) {
        return customerDAO.deleteCustomer(id);
    }

    @Override
    public Customer findById(int id) {
        return customerDAO.findById(id);
    }

    @Override
    public Customer findByIdCard(String idCard) {
        return customerDAO.findByIdCard(idCard);
    }

    @Override
    public Customer findByUserId(int userId) {
        return customerDAO.findByUserId(userId);
    }

    @Override
    public List<Customer> findAll() {
        return customerDAO.findAll();
    }

    @Override
    public List<Customer> findByPage(int page, int pageSize) {
        int offset = (page - 1) * pageSize;
        return customerDAO.findByPage(offset, pageSize);
    }

    @Override
    public List<Customer> findByName(String name) {
        return customerDAO.findByName(name);
    }

    @Override
    public int getTotalCount() {
        return customerDAO.getTotalCount();
    }
}