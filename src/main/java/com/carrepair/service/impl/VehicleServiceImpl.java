package com.carrepair.service.impl;

import com.carrepair.dao.VehicleDAO;
import com.carrepair.dao.impl.VehicleDAOImpl;
import com.carrepair.entity.Vehicle;
import com.carrepair.service.VehicleService;

import java.util.List;

public class VehicleServiceImpl implements VehicleService {
    private VehicleDAO vehicleDAO = new VehicleDAOImpl();

    @Override
    public boolean addVehicle(Vehicle vehicle) {
        // 检查车牌号是否已存在
        Vehicle existingVehicle = vehicleDAO.findByLicensePlate(vehicle.getLicensePlate());
        if (existingVehicle != null) {
            return false; // 车牌号已存在
        }
        return vehicleDAO.addVehicle(vehicle);
    }

    @Override
    public boolean updateVehicle(Vehicle vehicle) {
        // 检查车牌号是否被其他车辆使用
        Vehicle existingVehicle = vehicleDAO.findByLicensePlate(vehicle.getLicensePlate());
        if (existingVehicle != null && existingVehicle.getId() != vehicle.getId()) {
            return false; // 车牌号已被其他车辆使用
        }
        return vehicleDAO.updateVehicle(vehicle);
    }

    @Override
    public boolean deleteVehicle(int id) {
        return vehicleDAO.deleteVehicle(id);
    }

    @Override
    public Vehicle findById(int id) {
        return vehicleDAO.findById(id);
    }

    @Override
    public Vehicle findByLicensePlate(String licensePlate) {
        return vehicleDAO.findByLicensePlate(licensePlate);
    }

    @Override
    public List<Vehicle> findAll() {
        return vehicleDAO.findAll();
    }

    @Override
    public List<Vehicle> findByCustomerId(int customerId) {
        return vehicleDAO.findByCustomerId(customerId);
    }

    @Override
    public List<Vehicle> findByPage(int page, int pageSize) {
        int offset = (page - 1) * pageSize;
        return vehicleDAO.findByPage(offset, pageSize);
    }

    @Override
    public int getTotalCount() {
        return vehicleDAO.getTotalCount();
    }

    @Override
    public List<Vehicle> findByLicensePlateLike(String licensePlate) {
        return vehicleDAO.findByLicensePlateLike(licensePlate);
    }

    @Override
    public List<Vehicle> findByModel(String model) {
        return vehicleDAO.findByModel(model);
    }
    
    @Override
    public int getCountByCustomerId(int customerId) {
        return vehicleDAO.getCountByCustomerId(customerId);
    }
}