package com.carrepair.service.impl;

import com.carrepair.dao.PartsInventoryDAO;
import com.carrepair.dao.impl.PartsInventoryDAOImpl;
import com.carrepair.entity.PartsInventory;
import com.carrepair.service.PartsInventoryService;

import java.util.List;

public class PartsInventoryServiceImpl implements PartsInventoryService {
    private PartsInventoryDAO partsInventoryDAO = new PartsInventoryDAOImpl();

    @Override
    public boolean addPart(PartsInventory part) {
        // 检查零件编号是否已存在
        PartsInventory existingPart = partsInventoryDAO.findByPartNumber(part.getPartNumber());
        if (existingPart != null) {
            return false; // 零件编号已存在
        }
        return partsInventoryDAO.addPart(part);
    }

    @Override
    public boolean updatePart(PartsInventory part) {
        // 检查零件编号是否被其他零件使用
        PartsInventory existingPart = partsInventoryDAO.findByPartNumber(part.getPartNumber());
        if (existingPart != null && existingPart.getId() != part.getId()) {
            return false; // 零件编号已被其他零件使用
        }
        return partsInventoryDAO.updatePart(part);
    }

    @Override
    public boolean deletePart(int id) {
        return partsInventoryDAO.deletePart(id);
    }

    @Override
    public PartsInventory findById(int id) {
        return partsInventoryDAO.findById(id);
    }

    @Override
    public PartsInventory findByPartNumber(String partNumber) {
        return partsInventoryDAO.findByPartNumber(partNumber);
    }

    @Override
    public List<PartsInventory> findByPartName(String partName) {
        return partsInventoryDAO.findByPartName(partName);
    }

    @Override
    public List<PartsInventory> findAll() {
        return partsInventoryDAO.findAll();
    }

    @Override
    public List<PartsInventory> findByPage(int page, int pageSize) {
        int offset = (page - 1) * pageSize;
        return partsInventoryDAO.findByPage(offset, pageSize);
    }

    @Override
    public int getTotalCount() {
        return partsInventoryDAO.getTotalCount();
    }

    @Override
    public List<PartsInventory> findByCategory(String category) {
        return partsInventoryDAO.findByCategory(category);
    }

    @Override
    public boolean updateQuantity(int id, int quantity) {
        return partsInventoryDAO.updateQuantity(id, quantity);
    }

    @Override
    public boolean reduceQuantity(int id, int quantity) {
        PartsInventory part = partsInventoryDAO.findById(id);
        if (part != null && part.getRemainingQuantity() >= quantity) {
            int newQuantity = part.getRemainingQuantity() - quantity;
            return partsInventoryDAO.updateQuantity(id, newQuantity);
        }
        return false; // 库存不足
    }

    @Override
    public boolean increaseQuantity(int id, int quantity) {
        PartsInventory part = partsInventoryDAO.findById(id);
        if (part != null) {
            int newQuantity = part.getRemainingQuantity() + quantity;
            return partsInventoryDAO.updateQuantity(id, newQuantity);
        }
        return false;
    }
}