package com.carrepair.service.impl;

import com.carrepair.dao.OrderDetailDAO;
import com.carrepair.dao.impl.OrderDetailDAOImpl;
import com.carrepair.entity.OrderDetail;
import com.carrepair.service.OrderDetailService;

import java.util.List;

public class OrderDetailServiceImpl implements OrderDetailService {
    private OrderDetailDAO orderDetailDAO = new OrderDetailDAOImpl();

    @Override
    public boolean addOrderDetail(OrderDetail orderDetail) {
        return orderDetailDAO.addOrderDetail(orderDetail);
    }

    @Override
    public boolean addOrderDetails(List<OrderDetail> orderDetails) {
        return orderDetailDAO.addOrderDetails(orderDetails);
    }

    @Override
    public boolean updateOrderDetail(OrderDetail orderDetail) {
        return orderDetailDAO.updateOrderDetail(orderDetail);
    }

    @Override
    public boolean deleteOrderDetail(int id) {
        return orderDetailDAO.deleteOrderDetail(id);
    }

    @Override
    public OrderDetail findById(int id) {
        return orderDetailDAO.findById(id);
    }

    @Override
    public List<OrderDetail> findByOrderId(int repairOrderId) {
        return orderDetailDAO.findByOrderId(repairOrderId);
    }

    @Override
    public List<OrderDetail> findAll() {
        return orderDetailDAO.findAll();
    }

    @Override
    public boolean deleteByOrderId(int repairOrderId) {
        return orderDetailDAO.deleteByOrderId(repairOrderId);
    }
}