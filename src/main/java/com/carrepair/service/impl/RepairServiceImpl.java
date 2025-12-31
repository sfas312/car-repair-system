package com.carrepair.service.impl;

import com.carrepair.dao.RepairDAO;
import com.carrepair.dao.impl.RepairDAOImpl;
import com.carrepair.entity.Repair;
import com.carrepair.service.RepairService;

import java.util.List;

public class RepairServiceImpl implements RepairService {
    private RepairDAO repairDAO = new RepairDAOImpl();

    @Override
    public boolean addRepair(Repair repair) {
        // 检查维修编号是否已存在
        Repair existingRepair = repairDAO.findByRepairId(repair.getRepairId());
        if (existingRepair != null) {
            return false; // 维修编号已存在
        }
        return repairDAO.addRepair(repair);
    }

    @Override
    public boolean updateRepair(Repair repair) {
        return repairDAO.updateRepair(repair);
    }

    @Override
    public boolean deleteRepair(int id) {
        return repairDAO.deleteRepair(id);
    }

    @Override
    public Repair findById(int id) {
        return repairDAO.findById(id);
    }

    @Override
    public List<Repair> findByLicensePlate(String licensePlate) {
        return repairDAO.findByLicensePlate(licensePlate);
    }

    @Override
    public Repair findByRepairId(String repairId) {
        return repairDAO.findByRepairId(repairId);
    }

    @Override
    public List<Repair> findAll() {
        return repairDAO.findAll();
    }

    @Override
    public List<Repair> findByPage(int page, int pageSize) {
        int offset = (page - 1) * pageSize;
        return repairDAO.findByPage(offset, pageSize);
    }

    @Override
    public List<Repair> findByStatus(String status) {
        return repairDAO.findByStatus(status);
    }

    @Override
    public int getTotalCount() {
        return repairDAO.getTotalCount();
    }

    @Override
    public List<Repair> findByLicensePlateAndStatus(String licensePlate, String status) {
        return repairDAO.findByLicensePlateAndStatus(licensePlate, status);
    }
}