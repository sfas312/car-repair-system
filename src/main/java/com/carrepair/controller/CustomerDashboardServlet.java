package com.carrepair.controller;

import com.carrepair.entity.Customer;
import com.carrepair.entity.User;
import com.carrepair.service.*;
import com.carrepair.service.impl.*;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/customer/dashboard")
public class CustomerDashboardServlet extends HttpServlet {
    private CustomerService customerService = new CustomerServiceImpl();
    private VehicleService vehicleService = new VehicleServiceImpl();
    private CustomerFeedbackService customerFeedbackService = new CustomerFeedbackServiceImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        
        if (user == null || !"customer".equals(user.getRole())) {
            request.setAttribute("error", "您没有权限访问此页面！");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
            return;
        }
        
        // 获取当前客户信息（通过用户ID查找）
        Customer currentCustomer = customerService.findByUserId(user.getId());
        
        // 如果通过user_id找不到，尝试用用户名（身份证号）查找
        if (currentCustomer == null) {
            currentCustomer = customerService.findByIdCard(user.getUsername());
        }
        
        if (currentCustomer != null) {
            // 获取客户相关统计数据
            request.setAttribute("totalVehicles", vehicleService.getCountByCustomerId(currentCustomer.getId()));
            request.setAttribute("totalRepairs", 0); // 暂时设置为0，需要实现相关方法
            request.setAttribute("totalFeedbacks", customerFeedbackService.getCountByCustomerId(currentCustomer.getId()));
            request.setAttribute("avgSatisfaction", customerFeedbackService.getAverageSatisfactionScoreByCustomerId(currentCustomer.getId()));
        } else {
            // 找不到客户信息，使用默认值
            request.setAttribute("totalVehicles", 0);
            request.setAttribute("totalRepairs", 0);
            request.setAttribute("totalFeedbacks", 0);
            request.setAttribute("avgSatisfaction", 0.0);
        }
        
        request.getRequestDispatcher("/customer/dashboard.jsp").forward(request, response);
    }
}