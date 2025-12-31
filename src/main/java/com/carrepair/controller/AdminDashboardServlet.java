package com.carrepair.controller;

import com.carrepair.entity.User;
import com.carrepair.service.*;
import com.carrepair.service.impl.*;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/admin/dashboard")
public class AdminDashboardServlet extends HttpServlet {
    private CustomerService customerService = new CustomerServiceImpl();
    private VehicleService vehicleService = new VehicleServiceImpl();
    private MechanicService mechanicService = new MechanicServiceImpl();
    private RepairService repairService = new RepairServiceImpl();
    private RepairOrderService repairOrderService = new RepairOrderServiceImpl();
    private PartsInventoryService partsInventoryService = new PartsInventoryServiceImpl();
    private CustomerFeedbackService customerFeedbackService = new CustomerFeedbackServiceImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        
        if (user == null || !"admin".equals(user.getRole())) {
            request.setAttribute("error", "您没有权限访问此页面！");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
            return;
        }
        
        // 获取各种统计数据
        request.setAttribute("totalCustomers", customerService.getTotalCount());
        request.setAttribute("totalVehicles", vehicleService.getTotalCount());
        request.setAttribute("totalMechanics", mechanicService.getTotalCount());
        request.setAttribute("totalRepairs", repairService.getTotalCount());
        request.setAttribute("totalOrders", repairOrderService.getTotalCount());
        request.setAttribute("totalParts", partsInventoryService.getTotalCount());
        request.setAttribute("totalFeedbacks", customerFeedbackService.getTotalCount());
        request.setAttribute("avgSatisfaction", customerFeedbackService.getAverageSatisfactionScore());
        
        request.getRequestDispatcher("/admin/dashboard.jsp").forward(request, response);
    }
}