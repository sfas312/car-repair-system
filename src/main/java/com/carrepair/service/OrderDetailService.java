package com.carrepair.service;

import com.carrepair.entity.OrderDetail;

import java.util.List;

public interface OrderDetailService {
    // 添加订单明细
    boolean addOrderDetail(OrderDetail orderDetail);
    
    // 批量添加订单明细
    boolean addOrderDetails(List<OrderDetail> orderDetails);
    
    // 更新订单明细
    boolean updateOrderDetail(OrderDetail orderDetail);
    
    // 删除订单明细
    boolean deleteOrderDetail(int id);
    
    // 根据ID查找订单明细
    OrderDetail findById(int id);
    
    // 根据维修订单ID查找订单明细
    List<OrderDetail> findByOrderId(int repairOrderId);
    
    // 查找所有订单明细
    List<OrderDetail> findAll();
    
    // 根据维修订单ID删除所有明细
    boolean deleteByOrderId(int repairOrderId);
}