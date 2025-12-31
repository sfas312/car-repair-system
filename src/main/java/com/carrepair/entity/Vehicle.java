package com.carrepair.entity;

import java.util.Date;

public class Vehicle {
    private int id;
    private String model;
    private String licensePlate;
    private String color;
    private Date registrationTime;
    private int customerId;

    // 构造函数
    public Vehicle() {}

    public Vehicle(String model, String licensePlate, String color, int customerId) {
        this.model = model;
        this.licensePlate = licensePlate;
        this.color = color;
        this.customerId = customerId;
        this.registrationTime = new Date();
    }

    // Getter和Setter方法
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getModel() {
        return model;
    }

    public void setModel(String model) {
        this.model = model;
    }

    public String getLicensePlate() {
        return licensePlate;
    }

    public void setLicensePlate(String licensePlate) {
        this.licensePlate = licensePlate;
    }

    public String getColor() {
        return color;
    }

    public void setColor(String color) {
        this.color = color;
    }

    public Date getRegistrationTime() {
        return registrationTime;
    }

    public void setRegistrationTime(Date registrationTime) {
        this.registrationTime = registrationTime;
    }

    public int getCustomerId() {
        return customerId;
    }

    public void setCustomerId(int customerId) {
        this.customerId = customerId;
    }
}