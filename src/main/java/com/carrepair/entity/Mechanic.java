package com.carrepair.entity;

import java.util.Date;

public class Mechanic {
    private int id;
    private String employeeId;
    private String name;
    private String gender;
    private String idCard;
    private int experienceYears;
    private String phone;
    private Date createdTime;

    // 构造函数
    public Mechanic() {}

    public Mechanic(String employeeId, String name, String gender, String idCard, int experienceYears, String phone) {
        this.employeeId = employeeId;
        this.name = name;
        this.gender = gender;
        this.idCard = idCard;
        this.experienceYears = experienceYears;
        this.phone = phone;
    }

    // Getter和Setter方法
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getEmployeeId() {
        return employeeId;
    }

    public void setEmployeeId(String employeeId) {
        this.employeeId = employeeId;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getGender() {
        return gender;
    }

    public void setGender(String gender) {
        this.gender = gender;
    }

    public String getIdCard() {
        return idCard;
    }

    public void setIdCard(String idCard) {
        this.idCard = idCard;
    }

    public int getExperienceYears() {
        return experienceYears;
    }

    public void setExperienceYears(int experienceYears) {
        this.experienceYears = experienceYears;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public Date getCreatedTime() {
        return createdTime;
    }

    public void setCreatedTime(Date createdTime) {
        this.createdTime = createdTime;
    }
}