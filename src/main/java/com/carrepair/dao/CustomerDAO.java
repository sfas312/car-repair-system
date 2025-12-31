package com.carrepair.dao;
import com.carrepair.entity.Customer;

import java.util.List;

public interface CustomerDAO {
    // 添加客户
    boolean addCustomer(Customer customer);
    // 更新客户
    boolean updateCustomer(Customer customer);
    // 删除客户
    boolean deleteCustomer(int id);
    // 根据ID查找客户
    Customer findById(int id);
    // 根据身份证号查找客户
    Customer findByIdCard(String idCard);
    
    // 根据用户ID查找客户
    Customer findByUserId(int userId);
    
    // 查找所有客户
    List<Customer> findAll();
    
    // 分页查找客户
    List<Customer> findByPage(int offset, int pageSize);
    
    // 获取客户总数
    int getTotalCount();
    
    // 根据姓名查找客户
    List<Customer> findByName(String name);
}