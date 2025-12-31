package com.carrepair.service;

import com.carrepair.entity.Mechanic;

import java.util.List;

public interface MechanicService {
    // 添加维修人员
    boolean addMechanic(Mechanic mechanic);
    
    // 更新维修人员
    boolean updateMechanic(Mechanic mechanic);
    
    // 删除维修人员
    boolean deleteMechanic(int id);
    
    // 根据ID查找维修人员
    Mechanic findById(int id);
    
    // 根据工号查找维修人员
    Mechanic findByEmployeeId(String employeeId);
    
    // 根据身份证号查找维修人员
    Mechanic findByIdCard(String idCard);
    
    // 查找所有维修人员
    List<Mechanic> findAll();
    
    // 分页查找维修人员
    List<Mechanic> findByPage(int page, int pageSize);
    
    // 获取维修人员总数
    int getTotalCount();
    
    // 根据姓名查找维修人员
    List<Mechanic> findByName(String name);
}