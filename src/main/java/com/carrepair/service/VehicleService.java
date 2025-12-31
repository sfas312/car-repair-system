package com.carrepair.service;

import com.carrepair.entity.Vehicle;

import java.util.List;

public interface VehicleService {
    // 添加车辆
    boolean addVehicle(Vehicle vehicle);
    
    // 更新车辆
    boolean updateVehicle(Vehicle vehicle);
    
    // 删除车辆
    boolean deleteVehicle(int id);
    
    // 根据ID查找车辆
    Vehicle findById(int id);
    
    // 根据车牌号查找车辆
    Vehicle findByLicensePlate(String licensePlate);
    
    // 查找所有车辆
    List<Vehicle> findAll();
    
    // 根据客户ID查找车辆
    List<Vehicle> findByCustomerId(int customerId);
    
    // 分页查找车辆
    List<Vehicle> findByPage(int page, int pageSize);
    
    // 获取车辆总数
    int getTotalCount();
    
    // 根据车牌号模糊查询
    List<Vehicle> findByLicensePlateLike(String licensePlate);
    
    // 根据车型查询
    List<Vehicle> findByModel(String model);
    
    // 根据客户ID获取车辆数量
    int getCountByCustomerId(int customerId);
}