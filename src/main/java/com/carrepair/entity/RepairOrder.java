package com.carrepair.entity;

import java.util.Date;
import java.util.List;

public class RepairOrder {
    private int id;
    private String orderId;
    private String licensePlate;
    private double totalAmount;
    private Date repairTime;
    private Date createdTime;
    private List<OrderDetail> orderDetails; // 订单明细列表

    // 构造函数
    public RepairOrder() {}

    public RepairOrder(String orderId, String licensePlate, double totalAmount) {
        this.orderId = orderId;
        this.licensePlate = licensePlate;
        this.totalAmount = totalAmount;
        this.repairTime = new Date();
        this.createdTime = new Date();
    }

    // Getter和Setter方法
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getOrderId() {
        return orderId;
    }

    public void setOrderId(String orderId) {
        this.orderId = orderId;
    }

    public String getLicensePlate() {
        return licensePlate;
    }

    public void setLicensePlate(String licensePlate) {
        this.licensePlate = licensePlate;
    }

    public double getTotalAmount() {
        return totalAmount;
    }

    public void setTotalAmount(double totalAmount) {
        this.totalAmount = totalAmount;
    }

    public Date getRepairTime() {
        return repairTime;
    }

    public void setRepairTime(Date repairTime) {
        this.repairTime = repairTime;
    }

    public Date getCreatedTime() {
        return createdTime;
    }

    public void setCreatedTime(Date createdTime) {
        this.createdTime = createdTime;
    }

    public List<OrderDetail> getOrderDetails() {
        return orderDetails;
    }

    public void setOrderDetails(List<OrderDetail> orderDetails) {
        this.orderDetails = orderDetails;
    }
}