package com.carrepair.entity;

import java.util.Date;

public class Repair {
    private int id;
    private String licensePlate;
    private String repairId;
    private String status; // 待接车, 维修中, 已完成, 已取消
    private String faultDescription;
    private Date createdTime;
    private Date updatedTime;

    // 构造函数
    public Repair() {}

    public Repair(String licensePlate, String repairId, String status, String faultDescription) {
        this.licensePlate = licensePlate;
        this.repairId = repairId;
        this.status = status;
        this.faultDescription = faultDescription;
        this.createdTime = new Date();
        this.updatedTime = new Date();
    }

    // Getter和Setter方法
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getLicensePlate() {
        return licensePlate;
    }

    public void setLicensePlate(String licensePlate) {
        this.licensePlate = licensePlate;
    }

    public String getRepairId() {
        return repairId;
    }

    public void setRepairId(String repairId) {
        this.repairId = repairId;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public String getFaultDescription() {
        return faultDescription;
    }

    public void setFaultDescription(String faultDescription) {
        this.faultDescription = faultDescription;
    }

    public Date getCreatedTime() {
        return createdTime;
    }

    public void setCreatedTime(Date createdTime) {
        this.createdTime = createdTime;
    }

    public Date getUpdatedTime() {
        return updatedTime;
    }

    public void setUpdatedTime(Date updatedTime) {
        this.updatedTime = updatedTime;
    }
}