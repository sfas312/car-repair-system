package com.carrepair.dao;

import java.util.List;

/**
 * 客户车辆关联DAO接口
 * 处理客户与车辆的一对多关系
 */
public interface CustomerVehicleDAO {
    /**
     * 添加客户车辆关联
     */
    boolean addCustomerVehicle(int customerId, int vehicleId);
    
    /**
     * 删除客户车辆关联
     */
    boolean deleteCustomerVehicle(int customerId, int vehicleId);
    
    /**
     * 根据客户ID查找所有车辆ID
     */
    List<Integer> findVehicleIdsByCustomerId(int customerId);
    
    /**
     * 根据车辆ID查找所有客户ID
     */
    List<Integer> findCustomerIdsByVehicleId(int vehicleId);
    
    /**
     * 检查关联是否存在
     */
    boolean exists(int customerId, int vehicleId);
    
    /**
     * 删除客户的所有车辆关联
     */
    boolean deleteByCustomerId(int customerId);
    
    /**
     * 删除车辆的所有客户关联
     */
    boolean deleteByVehicleId(int vehicleId);
}
