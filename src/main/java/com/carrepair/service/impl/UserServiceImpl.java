package com.carrepair.service.impl;

import com.carrepair.dao.UserDAO;
import com.carrepair.dao.impl.UserDAOImpl;
import com.carrepair.entity.User;
import com.carrepair.service.UserService;

import java.util.List;

public class UserServiceImpl implements UserService {
    private UserDAO userDAO = new UserDAOImpl();

    @Override
    public User login(String username, String password) {
        return userDAO.login(username, password);
    }

    @Override
    public boolean addUser(User user) {
        // 检查用户名是否已存在
        User existingUser = userDAO.findByUsername(user.getUsername());
        if (existingUser != null) {
            return false; // 用户名已存在
        }
        return userDAO.addUser(user);
    }

    @Override
    public boolean updateUser(User user) {
        // 检查用户名是否被其他用户使用
        User existingUser = userDAO.findByUsername(user.getUsername());
        if (existingUser != null && existingUser.getId() != user.getId()) {
            return false; // 用户名已被其他用户使用
        }
        return userDAO.updateUser(user);
    }

    @Override
    public boolean deleteUser(int id) {
        return userDAO.deleteUser(id);
    }

    @Override
    public User findById(int id) {
        return userDAO.findById(id);
    }

    @Override
    public User findByUsername(String username) {
        return userDAO.findByUsername(username);
    }

    @Override
    public List<User> findAll() {
        return userDAO.findAll();
    }

    @Override
    public List<User> findByPage(int page, int pageSize) {
        int offset = (page - 1) * pageSize;
        return userDAO.findByPage(offset, pageSize);
    }

    @Override
    public int getTotalCount() {
        return userDAO.getTotalCount();
    }

    @Override
    public List<User> findByRole(String role) {
        return userDAO.findByRole(role);
    }
}