package com.carrepair.service.impl;

import com.carrepair.dao.RepairOrderDAO;
import com.carrepair.dao.impl.RepairOrderDAOImpl;
import com.carrepair.entity.RepairOrder;
import com.carrepair.service.RepairOrderService;

import java.util.List;

public class RepairOrderServiceImpl implements RepairOrderService {
    private RepairOrderDAO repairOrderDAO = new RepairOrderDAOImpl();

    @Override
    public boolean addRepairOrder(RepairOrder repairOrder) {
        // 检查订单编号是否已存在
        RepairOrder existingOrder = repairOrderDAO.findByOrderId(repairOrder.getOrderId());
        if (existingOrder != null) {
            return false; // 订单编号已存在
        }
        return repairOrderDAO.addRepairOrder(repairOrder);
    }

    @Override
    public boolean updateRepairOrder(RepairOrder repairOrder) {
        return repairOrderDAO.updateRepairOrder(repairOrder);
    }

    @Override
    public boolean deleteRepairOrder(int id) {
        return repairOrderDAO.deleteRepairOrder(id);
    }

    @Override
    public RepairOrder findById(int id) {
        return repairOrderDAO.findById(id);
    }

    @Override
    public RepairOrder findByOrderId(String orderId) {
        return repairOrderDAO.findByOrderId(orderId);
    }

    @Override
    public List<RepairOrder> findByLicensePlate(String licensePlate) {
        return repairOrderDAO.findByLicensePlate(licensePlate);
    }

    @Override
    public List<RepairOrder> findAll() {
        return repairOrderDAO.findAll();
    }

    @Override
    public List<RepairOrder> findByPage(int page, int pageSize) {
        int offset = (page - 1) * pageSize;
        return repairOrderDAO.findByPage(offset, pageSize);
    }

    @Override
    public int getTotalCount() {
        return repairOrderDAO.getTotalCount();
    }

    @Override
    public List<RepairOrder> findByLicensePlateLike(String licensePlate) {
        return repairOrderDAO.findByLicensePlateLike(licensePlate);
    }
}