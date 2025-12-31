package com.carrepair.controller;

import com.carrepair.entity.*;
import com.carrepair.service.*;
import com.carrepair.service.impl.*;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/repairOrder/*")
public class RepairOrderServlet extends HttpServlet {
    private RepairOrderService repairOrderService = new RepairOrderServiceImpl();
    private OrderDetailService orderDetailService = new OrderDetailServiceImpl();
    private VehicleService vehicleService = new VehicleServiceImpl();
    private PartsInventoryService partsInventoryService = new PartsInventoryServiceImpl();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String path = request.getPathInfo();
        
        switch (path) {
            case "/add":
                addRepairOrder(request, response);
                break;
            case "/update":
                updateRepairOrder(request, response);
                break;
            case "/delete":
                deleteRepairOrder(request, response);
                break;
            case "/addDetail":
                addOrderDetail(request, response);
                break;
            default:
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String path = request.getPathInfo();
        
        // 如果请求的是 JSP 文件，交给默认的 JSP Servlet 处理
        if (path != null && path.endsWith(".jsp")) {
            request.getServletContext().getNamedDispatcher("jsp").forward(request, response);
            return;
        }
        
        // 处理空路径
        if (path == null || path.equals("/")) {
            response.sendRedirect(request.getContextPath() + "/repairOrder/list");
            return;
        }
        
        switch (path) {
            case "/list":
                listRepairOrders(request, response);
                break;
            case "/view":
                viewRepairOrder(request, response);
                break;
            case "/add":
                showAddForm(request, response);
                break;
            case "/edit":
                showEditForm(request, response);
                break;
            case "/delete":
                deleteRepairOrder(request, response);
                break;
            default:
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    private void listRepairOrders(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        
        if (user == null || (!"admin".equals(user.getRole()) && !"mechanic".equals(user.getRole()))) {
            request.setAttribute("error", "您没有权限访问维修订单列表！");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
            return;
        }
        
        int page = 1;
        int pageSize = 10;
        
        if (request.getParameter("page") != null) {
            page = Integer.parseInt(request.getParameter("page"));
        }
        
        List<RepairOrder> repairOrders = repairOrderService.findByPage(page, pageSize);
        int totalCount = repairOrderService.getTotalCount();
        int totalPages = (int) Math.ceil((double) totalCount / pageSize);
        
        request.setAttribute("repairOrders", repairOrders);
        request.setAttribute("currentPage", page);
        request.setAttribute("totalPages", totalPages);
        request.setAttribute("totalCount", totalCount);
        
        if ("admin".equals(user.getRole()) || "mechanic".equals(user.getRole())) {
            request.getRequestDispatcher("/admin/repair_order_list.jsp").forward(request, response);
        } else {
            request.getRequestDispatcher("/error.jsp").forward(request, response);
        }
    }

    private void viewRepairOrder(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        
        if (user == null || (!"admin".equals(user.getRole()) && !"mechanic".equals(user.getRole()))) {
            request.setAttribute("error", "您没有权限查看维修订单！");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
            return;
        }
        
        int id = Integer.parseInt(request.getParameter("id"));
        RepairOrder repairOrder = repairOrderService.findById(id);
        
        if (repairOrder != null) {
            // 获取订单明细
            List<OrderDetail> orderDetails = orderDetailService.findByOrderId(repairOrder.getId());
            repairOrder.setOrderDetails(orderDetails);
            
            request.setAttribute("repairOrder", repairOrder);
            
            if ("admin".equals(user.getRole()) || "mechanic".equals(user.getRole())) {
                request.getRequestDispatcher("/admin/repair_order_view.jsp").forward(request, response);
            } else {
                request.getRequestDispatcher("/error.jsp").forward(request, response);
            }
        } else {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    private void showAddForm(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        
        if (user == null || (!"admin".equals(user.getRole()) && !"mechanic".equals(user.getRole()))) {
            request.setAttribute("error", "您没有权限添加维修订单！");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
            return;
        }
        
        // 获取所有车辆信息用于选择
        List<Vehicle> vehicles = vehicleService.findAll();
        request.setAttribute("vehicles", vehicles);
        
        if ("admin".equals(user.getRole()) || "mechanic".equals(user.getRole())) {
            request.getRequestDispatcher("/admin/repair_order_add.jsp").forward(request, response);
        } else {
            request.getRequestDispatcher("/error.jsp").forward(request, response);
        }
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        
        if (user == null || (!"admin".equals(user.getRole()) && !"mechanic".equals(user.getRole()))) {
            request.setAttribute("error", "您没有权限编辑维修订单！");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
            return;
        }
        
        int id = Integer.parseInt(request.getParameter("id"));
        RepairOrder repairOrder = repairOrderService.findById(id);
        
        if (repairOrder != null) {
            // 获取订单明细
            List<OrderDetail> orderDetails = orderDetailService.findByOrderId(repairOrder.getId());
            repairOrder.setOrderDetails(orderDetails);
            
            // 获取所有车辆信息用于选择
            List<Vehicle> vehicles = vehicleService.findAll();
            
            request.setAttribute("repairOrder", repairOrder);
            request.setAttribute("vehicles", vehicles);
            
            if ("admin".equals(user.getRole()) || "mechanic".equals(user.getRole())) {
                request.getRequestDispatcher("/admin/repair_order_edit.jsp").forward(request, response);
            } else {
                request.getRequestDispatcher("/error.jsp").forward(request, response);
            }
        } else {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    private void addRepairOrder(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        
        if (user == null || (!"admin".equals(user.getRole()) && !"mechanic".equals(user.getRole()))) {
            request.setAttribute("error", "您没有权限添加维修订单！");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
            return;
        }
        
        String orderId = request.getParameter("orderId");
        String licensePlate = request.getParameter("licensePlate");
        double totalAmount = Double.parseDouble(request.getParameter("totalAmount"));
        
        RepairOrder repairOrder = new RepairOrder(orderId, licensePlate, totalAmount);
        boolean success = repairOrderService.addRepairOrder(repairOrder);
        
        if (success) {
            response.sendRedirect(request.getContextPath() + "/repairOrder/list");
        } else {
            request.setAttribute("error", "添加维修订单失败，订单编号可能已存在！");
            request.getRequestDispatcher("/admin/repair_order_add.jsp").forward(request, response);
        }
    }

    private void updateRepairOrder(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        
        if (user == null || (!"admin".equals(user.getRole()) && !"mechanic".equals(user.getRole()))) {
            request.setAttribute("error", "您没有权限编辑维修订单！");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
            return;
        }
        
        int id = Integer.parseInt(request.getParameter("id"));
        String orderId = request.getParameter("orderId");
        String licensePlate = request.getParameter("licensePlate");
        double totalAmount = Double.parseDouble(request.getParameter("totalAmount"));
        
        RepairOrder repairOrder = repairOrderService.findById(id);
        if (repairOrder != null) {
            repairOrder.setOrderId(orderId);
            repairOrder.setLicensePlate(licensePlate);
            repairOrder.setTotalAmount(totalAmount);
            
            boolean success = repairOrderService.updateRepairOrder(repairOrder);
            if (success) {
                response.sendRedirect(request.getContextPath() + "/repairOrder/list");
            } else {
                request.setAttribute("error", "更新维修订单失败！");
                request.getRequestDispatcher("/admin/repair_order_edit.jsp").forward(request, response);
            }
        } else {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    private void deleteRepairOrder(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        
        if (user == null || (!"admin".equals(user.getRole()) && !"mechanic".equals(user.getRole()))) {
            request.setAttribute("error", "您没有权限删除维修订单！");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
            return;
        }
        
        int id = Integer.parseInt(request.getParameter("id"));
        RepairOrder repairOrder = repairOrderService.findById(id);
        
        if (repairOrder != null) {
            // 先删除订单明细
            orderDetailService.deleteByOrderId(repairOrder.getId());
            // 再删除订单
            boolean success = repairOrderService.deleteRepairOrder(id);
            
            if (success) {
                response.sendRedirect(request.getContextPath() + "/repairOrder/list");
            } else {
                request.setAttribute("error", "删除维修订单失败！");
                listRepairOrders(request, response);
            }
        } else {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    private void addOrderDetail(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        
        if (user == null || (!"admin".equals(user.getRole()) && !"mechanic".equals(user.getRole()))) {
            request.setAttribute("error", "您没有权限添加订单明细！");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
            return;
        }
        
        String orderId = request.getParameter("orderId");
        int partId = Integer.parseInt(request.getParameter("partId"));
        String partName = request.getParameter("partName");
        int quantity = Integer.parseInt(request.getParameter("quantity"));
        double unitPrice = Double.parseDouble(request.getParameter("unitPrice"));
        
        // 通过orderId查找订单,获取repairOrderId
        RepairOrder order = repairOrderService.findByOrderId(orderId);
        if (order == null) {
            request.setAttribute("error", "订单不存在！");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
            return;
        }
        
        OrderDetail orderDetail = new OrderDetail(order.getId(), partId, partName, quantity, unitPrice);
        boolean success = orderDetailService.addOrderDetail(orderDetail);
        
        if (success) {
            response.sendRedirect(request.getContextPath() + "/repairOrder/view?id=" + order.getId());
        } else {
            request.setAttribute("error", "添加订单明细失败！");
            request.getRequestDispatcher("/repairOrder/view?id=" + order.getId()).forward(request, response);
        }
    }
}