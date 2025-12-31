package com.carrepair.controller;

import com.carrepair.entity.User;
import com.carrepair.entity.Repair;
import com.carrepair.service.RepairService;
import com.carrepair.service.impl.RepairServiceImpl;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/repair/*")
public class RepairServlet extends HttpServlet {
    private RepairService repairService = new RepairServiceImpl();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String path = request.getPathInfo();
        
        switch (path) {
            case "/add":
                addRepair(request, response);
                break;
            case "/update":
                updateRepair(request, response);
                break;
            case "/delete":
                deleteRepair(request, response);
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
            response.sendRedirect(request.getContextPath() + "/repair/list");
            return;
        }
        
        switch (path) {
            case "/list":
                listRepairs(request, response);
                break;
            case "/view":
                viewRepair(request, response);
                break;
            case "/add":
                showAddForm(request, response);
                break;
            case "/edit":
                showEditForm(request, response);
                break;
            case "/delete":
                deleteRepair(request, response);
                break;
            default:
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    private void listRepairs(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        
        if (user == null || (!"admin".equals(user.getRole()) && !"mechanic".equals(user.getRole()))) {
            request.setAttribute("error", "您没有权限访问维修记录列表！");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
            return;
        }
        
        int page = 1;
        int pageSize = 10;
        
        if (request.getParameter("page") != null) {
            page = Integer.parseInt(request.getParameter("page"));
        }
        
        List<Repair> repairs = repairService.findByPage(page, pageSize);
        int totalCount = repairService.getTotalCount();
        int totalPages = (int) Math.ceil((double) totalCount / pageSize);
        
        request.setAttribute("repairs", repairs);
        request.setAttribute("currentPage", page);
        request.setAttribute("totalPages", totalPages);
        request.setAttribute("totalCount", totalCount);
        
        if ("admin".equals(user.getRole()) || "mechanic".equals(user.getRole())) {
            request.getRequestDispatcher("/admin/repair_list.jsp").forward(request, response);
        } else {
            request.getRequestDispatcher("/error.jsp").forward(request, response);
        }
    }

    private void viewRepair(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        
        if (user == null || (!"admin".equals(user.getRole()) && !"mechanic".equals(user.getRole()))) {
            request.setAttribute("error", "您没有权限查看维修记录！");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
            return;
        }
        
        int id = Integer.parseInt(request.getParameter("id"));
        Repair repair = repairService.findById(id);
        
        request.setAttribute("repair", repair);
        
        if ("admin".equals(user.getRole()) || "mechanic".equals(user.getRole())) {
            request.getRequestDispatcher("/admin/repair_view.jsp").forward(request, response);
        } else {
            request.getRequestDispatcher("/error.jsp").forward(request, response);
        }
    }

    private void showAddForm(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        
        if (user == null || (!"admin".equals(user.getRole()) && !"mechanic".equals(user.getRole()))) {
            request.setAttribute("error", "您没有权限添加维修记录！");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
            return;
        }
        
        if ("admin".equals(user.getRole()) || "mechanic".equals(user.getRole())) {
            request.getRequestDispatcher("/admin/repair_add.jsp").forward(request, response);
        } else {
            request.getRequestDispatcher("/error.jsp").forward(request, response);
        }
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        
        if (user == null || (!"admin".equals(user.getRole()) && !"mechanic".equals(user.getRole()))) {
            request.setAttribute("error", "您没有权限编辑维修记录！");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
            return;
        }
        
        int id = Integer.parseInt(request.getParameter("id"));
        Repair repair = repairService.findById(id);
        
        request.setAttribute("repair", repair);
        
        if ("admin".equals(user.getRole()) || "mechanic".equals(user.getRole())) {
            request.getRequestDispatcher("/admin/repair_edit.jsp").forward(request, response);
        } else {
            request.getRequestDispatcher("/error.jsp").forward(request, response);
        }
    }

    private void addRepair(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        
        if (user == null || (!"admin".equals(user.getRole()) && !"mechanic".equals(user.getRole()))) {
            request.setAttribute("error", "您没有权限添加维修记录！");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
            return;
        }
        
        String licensePlate = request.getParameter("licensePlate");
        String repairId = request.getParameter("repairId");
        String status = request.getParameter("status");
        String faultDescription = request.getParameter("faultDescription");
        
        Repair repair = new Repair(licensePlate, repairId, status, faultDescription);
        boolean success = repairService.addRepair(repair);
        
        if (success) {
            response.sendRedirect(request.getContextPath() + "/repair/list");
        } else {
            request.setAttribute("error", "添加维修记录失败，维修编号可能已存在！");
            if ("admin".equals(user.getRole())) {
                request.getRequestDispatcher("/admin/repair_add.jsp").forward(request, response);
            } else if ("mechanic".equals(user.getRole())) {
                request.getRequestDispatcher("/mechanic/repair_add.jsp").forward(request, response);
            } else {
                request.getRequestDispatcher("/error.jsp").forward(request, response);
            }
        }
    }

    private void updateRepair(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        
        if (user == null || (!"admin".equals(user.getRole()) && !"mechanic".equals(user.getRole()))) {
            request.setAttribute("error", "您没有权限编辑维修记录！");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
            return;
        }
        
        int id = Integer.parseInt(request.getParameter("id"));
        String licensePlate = request.getParameter("licensePlate");
        String repairId = request.getParameter("repairId");
        String status = request.getParameter("status");
        String faultDescription = request.getParameter("faultDescription");
        
        Repair repair = repairService.findById(id);
        if (repair != null) {
            repair.setLicensePlate(licensePlate);
            repair.setRepairId(repairId);
            repair.setStatus(status);
            repair.setFaultDescription(faultDescription);
            
            boolean success = repairService.updateRepair(repair);
            if (success) {
                response.sendRedirect(request.getContextPath() + "/repair/list");
            } else {
                request.setAttribute("error", "更新维修记录失败！");
                if ("admin".equals(user.getRole())) {
                    request.getRequestDispatcher("/admin/repair_edit.jsp").forward(request, response);
                } else if ("mechanic".equals(user.getRole())) {
                    request.getRequestDispatcher("/mechanic/repair_edit.jsp").forward(request, response);
                } else {
                    request.getRequestDispatcher("/error.jsp").forward(request, response);
                }
            }
        } else {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    private void deleteRepair(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        
        if (user == null || (!"admin".equals(user.getRole()) && !"mechanic".equals(user.getRole()))) {
            request.setAttribute("error", "您没有权限删除维修记录！");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
            return;
        }
        
        int id = Integer.parseInt(request.getParameter("id"));
        boolean success = repairService.deleteRepair(id);
        
        if (success) {
            response.sendRedirect(request.getContextPath() + "/repair/list");
        } else {
            request.setAttribute("error", "删除维修记录失败！");
            listRepairs(request, response);
        }
    }
}