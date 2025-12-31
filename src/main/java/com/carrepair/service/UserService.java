package com.carrepair.service;

import com.carrepair.entity.User;

import java.util.List;

public interface UserService {
    // 用户登录验证
    User login(String username, String password);
    
    // 添加用户
    boolean addUser(User user);
    
    // 更新用户
    boolean updateUser(User user);
    
    // 删除用户
    boolean deleteUser(int id);
    
    // 根据ID查找用户
    User findById(int id);
    
    // 根据用户名查找用户
    User findByUsername(String username);
    
    // 查找所有用户
    List<User> findAll();
    
    // 分页查找用户
    List<User> findByPage(int page, int pageSize);
    
    // 获取用户总数
    int getTotalCount();
    
    // 根据角色查找用户
    List<User> findByRole(String role);
}