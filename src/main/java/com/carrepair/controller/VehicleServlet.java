package com.carrepair.controller;

import com.carrepair.entity.Customer;
import com.carrepair.entity.User;
import com.carrepair.entity.Vehicle;
import com.carrepair.service.CustomerService;
import com.carrepair.service.VehicleService;
import com.carrepair.service.impl.CustomerServiceImpl;
import com.carrepair.service.impl.VehicleServiceImpl;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/vehicle/*")
public class VehicleServlet extends HttpServlet {
    private VehicleService vehicleService = new VehicleServiceImpl();
    private CustomerService customerService = new CustomerServiceImpl();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String path = request.getPathInfo();
        
        switch (path) {
            case "/add":
                addVehicle(request, response);
                break;
            case "/update":
                updateVehicle(request, response);
                break;
            case "/delete":
                deleteVehicle(request, response);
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
            response.sendRedirect(request.getContextPath() + "/vehicle/list");
            return;
        }
        
        switch (path) {
            case "/list":
                listVehicles(request, response);
                break;
            case "/view":
                viewVehicle(request, response);
                break;
            case "/add":
                showAddForm(request, response);
                break;
            case "/edit":
                showEditForm(request, response);
                break;
            case "/delete":
                deleteVehicle(request, response);
                break;
            default:
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    private void listVehicles(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        
        if (user == null || (!"admin".equals(user.getRole()) && !"mechanic".equals(user.getRole()))) {
            request.setAttribute("error", "您没有权限访问车辆列表！");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
            return;
        }
        
        int page = 1;
        int pageSize = 10;
        
        if (request.getParameter("page") != null) {
            page = Integer.parseInt(request.getParameter("page"));
        }
        
        List<Vehicle> vehicles = vehicleService.findByPage(page, pageSize);
        int totalCount = vehicleService.getTotalCount();
        int totalPages = (int) Math.ceil((double) totalCount / pageSize);
        
        request.setAttribute("vehicles", vehicles);
        request.setAttribute("currentPage", page);
        request.setAttribute("totalPages", totalPages);
        request.setAttribute("totalCount", totalCount);
        
        if ("admin".equals(user.getRole()) || "mechanic".equals(user.getRole())) {
            request.getRequestDispatcher("/admin/vehicle_list.jsp").forward(request, response);
        } else {
            request.getRequestDispatcher("/error.jsp").forward(request, response);
        }
    }

    private void viewVehicle(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        
        if (user == null || (!"admin".equals(user.getRole()) && !"mechanic".equals(user.getRole()))) {
            request.setAttribute("error", "您没有权限查看车辆信息！");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
            return;
        }
        
        int id = Integer.parseInt(request.getParameter("id"));
        Vehicle vehicle = vehicleService.findById(id);
        
        if (vehicle != null) {
            // 获取车辆所属客户信息
            Customer customer = customerService.findById(vehicle.getCustomerId());
            request.setAttribute("vehicle", vehicle);
            request.setAttribute("customer", customer);
            
            if ("admin".equals(user.getRole()) || "mechanic".equals(user.getRole())) {
                request.getRequestDispatcher("/admin/vehicle_view.jsp").forward(request, response);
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
            request.setAttribute("error", "您没有权限添加车辆！");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
            return;
        }
        
        // 获取所有客户列表用于选择
        List<Customer> customers = customerService.findAll();
        request.setAttribute("customers", customers);
        
        if ("admin".equals(user.getRole()) || "mechanic".equals(user.getRole())) {
            request.getRequestDispatcher("/admin/vehicle_add.jsp").forward(request, response);
        } else {
            request.getRequestDispatcher("/error.jsp").forward(request, response);
        }
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        
        if (user == null || (!"admin".equals(user.getRole()) && !"mechanic".equals(user.getRole()))) {
            request.setAttribute("error", "您没有权限编辑车辆信息！");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
            return;
        }
        
        int id = Integer.parseInt(request.getParameter("id"));
        Vehicle vehicle = vehicleService.findById(id);
        
        if (vehicle != null) {
            // 获取所有客户列表用于选择
            List<Customer> customers = customerService.findAll();
            request.setAttribute("vehicle", vehicle);
            request.setAttribute("customers", customers);
            
            if ("admin".equals(user.getRole()) || "mechanic".equals(user.getRole())) {
                request.getRequestDispatcher("/admin/vehicle_edit.jsp").forward(request, response);
            } else {
                request.getRequestDispatcher("/error.jsp").forward(request, response);
            }
        } else {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    private void addVehicle(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        
        if (user == null || (!"admin".equals(user.getRole()) && !"mechanic".equals(user.getRole()))) {
            request.setAttribute("error", "您没有权限添加车辆！");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
            return;
        }
        
        String model = request.getParameter("model");
        String licensePlate = request.getParameter("licensePlate");
        String color = request.getParameter("color");
        int customerId = Integer.parseInt(request.getParameter("customerId"));
        
        Vehicle vehicle = new Vehicle(model, licensePlate, color, customerId);
        boolean success = vehicleService.addVehicle(vehicle);
        
        if (success) {
            response.sendRedirect(request.getContextPath() + "/vehicle/list");
        } else {
            request.setAttribute("error", "添加车辆失败，车牌号可能已存在！");
            showAddForm(request, response);
        }
    }

    private void updateVehicle(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        
        if (user == null || (!"admin".equals(user.getRole()) && !"mechanic".equals(user.getRole()))) {
            request.setAttribute("error", "您没有权限编辑车辆信息！");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
            return;
        }
        
        int id = Integer.parseInt(request.getParameter("id"));
        String model = request.getParameter("model");
        String licensePlate = request.getParameter("licensePlate");
        String color = request.getParameter("color");
        int customerId = Integer.parseInt(request.getParameter("customerId"));
        
        Vehicle vehicle = vehicleService.findById(id);
        if (vehicle != null) {
            vehicle.setModel(model);
            vehicle.setLicensePlate(licensePlate);
            vehicle.setColor(color);
            vehicle.setCustomerId(customerId);
            
            boolean success = vehicleService.updateVehicle(vehicle);
            if (success) {
                response.sendRedirect(request.getContextPath() + "/vehicle/list");
            } else {
                request.setAttribute("error", "更新车辆信息失败，车牌号可能已被其他车辆使用！");
                showEditForm(request, response);
            }
        } else {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    private void deleteVehicle(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        
        if (user == null || (!"admin".equals(user.getRole()) && !"mechanic".equals(user.getRole()))) {
            request.setAttribute("error", "您没有权限删除车辆！");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
            return;
        }
        
        int id = Integer.parseInt(request.getParameter("id"));
        boolean success = vehicleService.deleteVehicle(id);
        
        if (success) {
            response.sendRedirect(request.getContextPath() + "/vehicle/list");
        } else {
            request.setAttribute("error", "删除车辆失败！");
            listVehicles(request, response);
        }
    }
}