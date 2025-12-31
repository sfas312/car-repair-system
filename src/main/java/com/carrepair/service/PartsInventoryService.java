package com.carrepair.service;

import com.carrepair.entity.PartsInventory;

import java.util.List;

public interface PartsInventoryService {
    // 添加零件
    boolean addPart(PartsInventory part);
    
    // 更新零件
    boolean updatePart(PartsInventory part);
    
    // 删除零件
    boolean deletePart(int id);
    
    // 根据ID查找零件
    PartsInventory findById(int id);
    
    // 根据零件编号查找零件
    PartsInventory findByPartNumber(String partNumber);
    
    // 根据零件名称查找零件
    List<PartsInventory> findByPartName(String partName);
    
    // 查找所有零件
    List<PartsInventory> findAll();
    
    // 分页查找零件
    List<PartsInventory> findByPage(int page, int pageSize);
    
    // 获取零件总数
    int getTotalCount();
    
    // 根据分类查找零件
    List<PartsInventory> findByCategory(String category);
    
    // 更新零件库存数量
    boolean updateQuantity(int id, int quantity);
    
    // 减少零件库存数量
    boolean reduceQuantity(int id, int quantity);
    
    // 增加零件库存数量
    boolean increaseQuantity(int id, int quantity);
}