package com.carrepair.service;

import com.carrepair.entity.RepairOrder;

import java.util.List;

public interface RepairOrderService {
    // 添加维修订单
    boolean addRepairOrder(RepairOrder repairOrder);
    
    // 更新维修订单
    boolean updateRepairOrder(RepairOrder repairOrder);
    
    // 删除维修订单
    boolean deleteRepairOrder(int id);
    
    // 根据ID查找维修订单
    RepairOrder findById(int id);
    
    // 根据订单编号查找维修订单
    RepairOrder findByOrderId(String orderId);
    
    // 根据车牌号查找维修订单
    List<RepairOrder> findByLicensePlate(String licensePlate);
    
    // 查找所有维修订单
    List<RepairOrder> findAll();
    
    // 分页查找维修订单
    List<RepairOrder> findByPage(int page, int pageSize);
    
    // 获取维修订单总数
    int getTotalCount();
    
    // 根据车牌号模糊查询
    List<RepairOrder> findByLicensePlateLike(String licensePlate);
}