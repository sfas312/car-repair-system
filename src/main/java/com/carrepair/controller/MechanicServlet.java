package com.carrepair.controller;

import com.carrepair.entity.User;
import com.carrepair.entity.Mechanic;
import com.carrepair.service.MechanicService;
import com.carrepair.service.impl.MechanicServiceImpl;

import com.carrepair.service.VehicleService;
import com.carrepair.service.RepairService;
import com.carrepair.service.RepairOrderService;
import com.carrepair.service.PartsInventoryService;
import com.carrepair.service.impl.VehicleServiceImpl;
import com.carrepair.service.impl.RepairServiceImpl;
import com.carrepair.service.impl.RepairOrderServiceImpl;
import com.carrepair.service.impl.PartsInventoryServiceImpl;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/mechanic/*")
public class MechanicServlet extends HttpServlet {
    private MechanicService mechanicService = new MechanicServiceImpl();
    private VehicleService vehicleService = new VehicleServiceImpl();
    private RepairService repairService = new RepairServiceImpl();
    private RepairOrderService repairOrderService = new RepairOrderServiceImpl();
    private PartsInventoryService partsInventoryService = new PartsInventoryServiceImpl();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String path = request.getPathInfo();
        
        switch (path) {
            case "/add":
                addMechanic(request, response);
                break;
            case "/update":
                updateMechanic(request, response);
                break;
            case "/delete":
                deleteMechanic(request, response);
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
            response.sendRedirect(request.getContextPath() + "/mechanic/list");
            return;
        }
        
        switch (path) {
            case "/dashboard":
                showDashboard(request, response);
                break;
            case "/list":
                listMechanics(request, response);
                break;
            case "/view":
                viewMechanic(request, response);
                break;
            case "/add":
                showAddForm(request, response);
                break;
            case "/edit":
                showEditForm(request, response);
                break;
            case "/delete":
                deleteMechanic(request, response);
                break;
            default:
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    private void listMechanics(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        
        if (user == null || !"admin".equals(user.getRole())) {
            request.setAttribute("error", "您没有权限访问维修人员列表！");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
            return;
        }
        
        int page = 1;
        int pageSize = 10;
        
        if (request.getParameter("page") != null) {
            page = Integer.parseInt(request.getParameter("page"));
        }
        
        List<Mechanic> mechanics = mechanicService.findByPage(page, pageSize);
        int totalCount = mechanicService.getTotalCount();
        int totalPages = (int) Math.ceil((double) totalCount / pageSize);
        
        request.setAttribute("mechanics", mechanics);
        request.setAttribute("currentPage", page);
        request.setAttribute("totalPages", totalPages);
        request.setAttribute("totalCount", totalCount);
        
        request.getRequestDispatcher("/admin/mechanic_list.jsp").forward(request, response);
    }

    private void viewMechanic(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        
        if (user == null || !"admin".equals(user.getRole())) {
            request.setAttribute("error", "您没有权限查看维修人员信息！");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
            return;
        }
        
        int id = Integer.parseInt(request.getParameter("id"));
        Mechanic mechanic = mechanicService.findById(id);
        
        request.setAttribute("mechanic", mechanic);
        request.getRequestDispatcher("/admin/mechanic_view.jsp").forward(request, response);
    }

    private void showAddForm(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        
        if (user == null || !"admin".equals(user.getRole())) {
            request.setAttribute("error", "您没有权限添加维修人员！");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
            return;
        }
        
        request.getRequestDispatcher("/admin/mechanic_add.jsp").forward(request, response);
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        
        if (user == null || !"admin".equals(user.getRole())) {
            request.setAttribute("error", "您没有权限编辑维修人员信息！");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
            return;
        }
        
        int id = Integer.parseInt(request.getParameter("id"));
        Mechanic mechanic = mechanicService.findById(id);
        
        request.setAttribute("mechanic", mechanic);
        request.getRequestDispatcher("/admin/mechanic_edit.jsp").forward(request, response);
    }

    private void addMechanic(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        
        if (user == null || !"admin".equals(user.getRole())) {
            request.setAttribute("error", "您没有权限添加维修人员！");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
            return;
        }
        
        String employeeId = request.getParameter("employeeId");
        String name = request.getParameter("name");
        String gender = request.getParameter("gender");
        String idCard = request.getParameter("idCard");
        int experienceYears = Integer.parseInt(request.getParameter("experienceYears"));
        String phone = request.getParameter("phone");
        
        Mechanic mechanic = new Mechanic(employeeId, name, gender, idCard, experienceYears, phone);
        boolean success = mechanicService.addMechanic(mechanic);
        
        if (success) {
            response.sendRedirect(request.getContextPath() + "/mechanic/list");
        } else {
            request.setAttribute("error", "添加维修人员失败，工号或身份证号可能已存在！");
            request.getRequestDispatcher("/admin/mechanic_add.jsp").forward(request, response);
        }
    }

    private void updateMechanic(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        
        if (user == null || !"admin".equals(user.getRole())) {
            request.setAttribute("error", "您没有权限编辑维修人员信息！");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
            return;
        }
        
        int id = Integer.parseInt(request.getParameter("id"));
        String employeeId = request.getParameter("employeeId");
        String name = request.getParameter("name");
        String gender = request.getParameter("gender");
        String idCard = request.getParameter("idCard");
        int experienceYears = Integer.parseInt(request.getParameter("experienceYears"));
        String phone = request.getParameter("phone");
        
        Mechanic mechanic = mechanicService.findById(id);
        if (mechanic != null) {
            mechanic.setEmployeeId(employeeId);
            mechanic.setName(name);
            mechanic.setGender(gender);
            mechanic.setIdCard(idCard);
            mechanic.setExperienceYears(experienceYears);
            mechanic.setPhone(phone);
            
            boolean success = mechanicService.updateMechanic(mechanic);
            if (success) {
                response.sendRedirect(request.getContextPath() + "/mechanic/list");
            } else {
                request.setAttribute("error", "更新维修人员信息失败，工号或身份证号可能已被其他人员使用！");
                request.getRequestDispatcher("/admin/mechanic_edit.jsp").forward(request, response);
            }
        } else {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    private void deleteMechanic(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        
        if (user == null || !"admin".equals(user.getRole())) {
            request.setAttribute("error", "您没有权限删除维修人员！");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
            return;
        }
        
        int id = Integer.parseInt(request.getParameter("id"));
        boolean success = mechanicService.deleteMechanic(id);
        
        if (success) {
            response.sendRedirect(request.getContextPath() + "/mechanic/list");
        } else {
            request.setAttribute("error", "删除维修人员失败！");
            listMechanics(request, response);
        }
    }

    private void showDashboard(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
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