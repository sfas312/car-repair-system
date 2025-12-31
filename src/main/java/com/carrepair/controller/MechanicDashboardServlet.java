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

@WebServlet("/mechanic/dashboard")
public class MechanicDashboardServlet extends HttpServlet {
    private VehicleService vehicleService = new VehicleServiceImpl();
    private RepairService repairService = new RepairServiceImpl();
    private RepairOrderService repairOrderService = new RepairOrderServiceImpl();
    private PartsInventoryService partsInventoryService = new PartsInventoryServiceImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        
        if (user == null || !"mechanic".equals(user.getRole())) {
            request.setAttribute("error", "您没有权限访问此页面！");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
            return;
        }
        
        // 获取维修人员相关统计数据
        request.setAttribute("totalVehicles", vehicleService.getTotalCount());
        request.setAttribute("totalRepairs", repairService.getTotalCount());
        request.setAttribute("totalOrders", repairOrderService.getTotalCount());
        request.setAttribute("totalParts", partsInventoryService.getTotalCount());
        
        request.getRequestDispatcher("/mechanic/dashboard.jsp").forward(request, response);
    }
}