package com.carrepair.controller;

import com.carrepair.entity.User;
import com.carrepair.entity.PartsInventory;
import com.carrepair.service.PartsInventoryService;
import com.carrepair.service.impl.PartsInventoryServiceImpl;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/parts/*")
public class PartsInventoryServlet extends HttpServlet {
    private PartsInventoryService partsInventoryService = new PartsInventoryServiceImpl();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String path = request.getPathInfo();
        
        switch (path) {
            case "/add":
                addPart(request, response);
                break;
            case "/update":
                updatePart(request, response);
                break;
            case "/delete":
                deletePart(request, response);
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
            response.sendRedirect(request.getContextPath() + "/parts/list");
            return;
        }
        
        switch (path) {
            case "/list":
                listParts(request, response);
                break;
            case "/view":
                viewPart(request, response);
                break;
            case "/add":
                showAddForm(request, response);
                break;
            case "/edit":
                showEditForm(request, response);
                break;
            case "/delete":
                deletePart(request, response);
                break;
            default:
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    private void listParts(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        
        if (user == null || (!"admin".equals(user.getRole()) && !"mechanic".equals(user.getRole()))) {
            request.setAttribute("error", "您没有权限访问零件库存列表！");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
            return;
        }
        
        int page = 1;
        int pageSize = 10;
        
        if (request.getParameter("page") != null) {
            page = Integer.parseInt(request.getParameter("page"));
        }
        
        List<PartsInventory> parts = partsInventoryService.findByPage(page, pageSize);
        int totalCount = partsInventoryService.getTotalCount();
        int totalPages = (int) Math.ceil((double) totalCount / pageSize);
        
        request.setAttribute("parts", parts);
        request.setAttribute("currentPage", page);
        request.setAttribute("totalPages", totalPages);
        request.setAttribute("totalCount", totalCount);
        
        if ("admin".equals(user.getRole()) || "mechanic".equals(user.getRole())) {
            request.getRequestDispatcher("/admin/parts_list.jsp").forward(request, response);
        } else {
            request.getRequestDispatcher("/error.jsp").forward(request, response);
        }
    }

    private void viewPart(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        
        if (user == null || (!"admin".equals(user.getRole()) && !"mechanic".equals(user.getRole()))) {
            request.setAttribute("error", "您没有权限查看零件信息！");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
            return;
        }
        
        int id = Integer.parseInt(request.getParameter("id"));
        PartsInventory part = partsInventoryService.findById(id);
        
        request.setAttribute("part", part);
        
        if ("admin".equals(user.getRole()) || "mechanic".equals(user.getRole())) {
            request.getRequestDispatcher("/admin/parts_view.jsp").forward(request, response);
        } else {
            request.getRequestDispatcher("/error.jsp").forward(request, response);
        }
    }

    private void showAddForm(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        
        if (user == null || (!"admin".equals(user.getRole()) && !"mechanic".equals(user.getRole()))) {
            request.setAttribute("error", "您没有权限添加零件！");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
            return;
        }
        
        if ("admin".equals(user.getRole()) || "mechanic".equals(user.getRole())) {
            request.getRequestDispatcher("/admin/parts_add.jsp").forward(request, response);
        } else {
            request.getRequestDispatcher("/error.jsp").forward(request, response);
        }
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        
        if (user == null || (!"admin".equals(user.getRole()) && !"mechanic".equals(user.getRole()))) {
            request.setAttribute("error", "您没有权限编辑零件信息！");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
            return;
        }
        
        int id = Integer.parseInt(request.getParameter("id"));
        PartsInventory part = partsInventoryService.findById(id);
        
        request.setAttribute("part", part);
        
        if ("admin".equals(user.getRole()) || "mechanic".equals(user.getRole())) {
            request.getRequestDispatcher("/admin/parts_edit.jsp").forward(request, response);
        } else {
            request.getRequestDispatcher("/error.jsp").forward(request, response);
        }
    }

    private void addPart(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        
        if (user == null || (!"admin".equals(user.getRole()) && !"mechanic".equals(user.getRole()))) {
            request.setAttribute("error", "您没有权限添加零件！");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
            return;
        }
        
        String partNumber = request.getParameter("partNumber");
        String partName = request.getParameter("partName");
        int remainingQuantity = Integer.parseInt(request.getParameter("remainingQuantity"));
        String category = request.getParameter("category");
        String description = request.getParameter("description");
        
        PartsInventory part = new PartsInventory(partNumber, partName, remainingQuantity, category, description);
        boolean success = partsInventoryService.addPart(part);
        
        if (success) {
            response.sendRedirect(request.getContextPath() + "/parts/list");
        } else {
            request.setAttribute("error", "添加零件失败，零件编号可能已存在！");
            request.getRequestDispatcher("/admin/parts_add.jsp").forward(request, response);
        }
    }

    private void updatePart(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        
        if (user == null || (!"admin".equals(user.getRole()) && !"mechanic".equals(user.getRole()))) {
            request.setAttribute("error", "您没有权限编辑零件信息！");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
            return;
        }
        
        int id = Integer.parseInt(request.getParameter("id"));
        String partNumber = request.getParameter("partNumber");
        String partName = request.getParameter("partName");
        int remainingQuantity = Integer.parseInt(request.getParameter("remainingQuantity"));
        String category = request.getParameter("category");
        String description = request.getParameter("description");
        
        PartsInventory part = partsInventoryService.findById(id);
        if (part != null) {
            part.setPartNumber(partNumber);
            part.setPartName(partName);
            part.setRemainingQuantity(remainingQuantity);
            part.setCategory(category);
            part.setDescription(description);
            
            boolean success = partsInventoryService.updatePart(part);
            if (success) {
                response.sendRedirect(request.getContextPath() + "/parts/list");
            } else {
                request.setAttribute("error", "更新零件信息失败，零件编号可能已被其他零件使用！");
                request.getRequestDispatcher("/admin/parts_edit.jsp").forward(request, response);
            }
        } else {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    private void deletePart(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        
        if (user == null || (!"admin".equals(user.getRole()) && !"mechanic".equals(user.getRole()))) {
            request.setAttribute("error", "您没有权限删除零件！");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
            return;
        }
        
        int id = Integer.parseInt(request.getParameter("id"));
        boolean success = partsInventoryService.deletePart(id);
        
        if (success) {
            response.sendRedirect(request.getContextPath() + "/parts/list");
        } else {
            request.setAttribute("error", "删除零件失败！");
            listParts(request, response);
        }
    }
}