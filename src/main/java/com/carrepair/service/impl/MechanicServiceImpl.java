package com.carrepair.service.impl;

import com.carrepair.dao.MechanicDAO;
import com.carrepair.dao.impl.MechanicDAOImpl;
import com.carrepair.entity.Mechanic;
import com.carrepair.service.MechanicService;

import java.util.List;

public class MechanicServiceImpl implements MechanicService {
    private MechanicDAO mechanicDAO = new MechanicDAOImpl();

    @Override
    public boolean addMechanic(Mechanic mechanic) {
        // 检查工号是否已存在
        Mechanic existingMechanic = mechanicDAO.findByEmployeeId(mechanic.getEmployeeId());
        if (existingMechanic != null) {
            return false; // 工号已存在
        }
        // 检查身份证号是否已存在
        Mechanic existingMechanicByIdCard = mechanicDAO.findByIdCard(mechanic.getIdCard());
        if (existingMechanicByIdCard != null) {
            return false; // 身份证号已存在
        }
        return mechanicDAO.addMechanic(mechanic);
    }
    @Override
    public boolean updateMechanic(Mechanic mechanic) {
        // 检查工号是否被其他维修人员使用
        Mechanic existingMechanic = mechanicDAO.findByEmployeeId(mechanic.getEmployeeId());
        if (existingMechanic != null && existingMechanic.getId() != mechanic.getId()) {
            return false; // 工号已被其他维修人员使用
        }
        
        // 检查身份证号是否被其他维修人员使用
        Mechanic existingMechanicByIdCard = mechanicDAO.findByIdCard(mechanic.getIdCard());
        if (existingMechanicByIdCard != null && existingMechanicByIdCard.getId() != mechanic.getId()) {
            return false; // 身份证号已被其他维修人员使用
        }
        
        return mechanicDAO.updateMechanic(mechanic);
    }

    @Override
    public boolean deleteMechanic(int id) {
        return mechanicDAO.deleteMechanic(id);
    }

    @Override
    public Mechanic findById(int id) {
        return mechanicDAO.findById(id);
    }

    @Override
    public Mechanic findByEmployeeId(String employeeId) {
        return mechanicDAO.findByEmployeeId(employeeId);
    }

    @Override
    public Mechanic findByIdCard(String idCard) {
        return mechanicDAO.findByIdCard(idCard);
    }

    @Override
    public List<Mechanic> findAll() {
        return mechanicDAO.findAll();
    }

    @Override
    public List<Mechanic> findByPage(int page, int pageSize) {
        int offset = (page - 1) * pageSize;
        return mechanicDAO.findByPage(offset, pageSize);
    }

    @Override
    public int getTotalCount() {
        return mechanicDAO.getTotalCount();
    }

    @Override
    public List<Mechanic> findByName(String name) {
        return mechanicDAO.findByName(name);
    }
}