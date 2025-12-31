package com.carrepair.entity;

import java.util.Date;

public class CustomerFeedback {
    private int id;
    private int customerId;
    private String message;
    private int satisfactionScore; // 1-5分
    private Date createdTime;

    // 构造函数
    public CustomerFeedback() {}

    public CustomerFeedback(int customerId, String message, int satisfactionScore) {
        this.customerId = customerId;
        this.message = message;
        this.satisfactionScore = satisfactionScore;
        this.createdTime = new Date();
    }

    // Getter和Setter方法
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getCustomerId() {
        return customerId;
    }

    public void setCustomerId(int customerId) {
        this.customerId = customerId;
    }

    public String getMessage() {
        return message;
    }

    public void setMessage(String message) {
        this.message = message;
    }

    public int getSatisfactionScore() {
        return satisfactionScore;
    }

    public void setSatisfactionScore(int satisfactionScore) {
        this.satisfactionScore = satisfactionScore;
    }

    public Date getCreatedTime() {
        return createdTime;
    }

    public void setCreatedTime(Date createdTime) {
        this.createdTime = createdTime;
    }
}