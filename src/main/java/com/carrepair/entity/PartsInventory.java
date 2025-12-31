package com.carrepair.entity;

import java.util.Date;

public class PartsInventory {
    private int id;
    private String partNumber;
    private String partName;
    private int remainingQuantity;
    private String category;
    private String description;
    private Date createdTime;

    // 构造函数
    public PartsInventory() {}

    public PartsInventory(String partNumber, String partName, int remainingQuantity, String category, String description) {
        this.partNumber = partNumber;
        this.partName = partName;
        this.remainingQuantity = remainingQuantity;
        this.category = category;
        this.description = description;
        this.createdTime = new Date();
    }

    // Getter和Setter方法
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getPartNumber() {
        return partNumber;
    }

    public void setPartNumber(String partNumber) {
        this.partNumber = partNumber;
    }

    public String getPartName() {
        return partName;
    }

    public void setPartName(String partName) {
        this.partName = partName;
    }

    public int getRemainingQuantity() {
        return remainingQuantity;
    }

    public void setRemainingQuantity(int remainingQuantity) {
        this.remainingQuantity = remainingQuantity;
    }

    public String getCategory() {
        return category;
    }

    public void setCategory(String category) {
        this.category = category;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public Date getCreatedTime() {
        return createdTime;
    }

    public void setCreatedTime(Date createdTime) {
        this.createdTime = createdTime;
    }
}