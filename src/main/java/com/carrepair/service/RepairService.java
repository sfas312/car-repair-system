package com.carrepair.service;

import com.carrepair.entity.Repair;

import java.util.List;

public interface RepairService {
    // 添加维修记录
    boolean addRepair(Repair repair);
    
    // 更新维修记录
    boolean updateRepair(Repair repair);
    
    // 删除维修记录
    boolean deleteRepair(int id);
    
    // 根据ID查找维修记录
    Repair findById(int id);
    
    // 根据车牌号查找维修记录
    List<Repair> findByLicensePlate(String licensePlate);
    
    // 根据维修编号查找维修记录
    Repair findByRepairId(String repairId);
    
    // 查找所有维修记录
    List<Repair> findAll();
    
    // 分页查找维修记录
    List<Repair> findByPage(int page, int pageSize);
    
    // 根据状态查找维修记录
    List<Repair> findByStatus(String status);
    
    // 获取维修记录总数
    int getTotalCount();
    
    // 根据车牌号和状态查找维修记录
    List<Repair> findByLicensePlateAndStatus(String licensePlate, String status);
}