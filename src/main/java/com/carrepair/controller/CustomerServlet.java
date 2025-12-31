package com.carrepair.controller;

import com.carrepair.entity.Customer;
import com.carrepair.entity.User;
import com.carrepair.service.CustomerService;
import com.carrepair.service.impl.CustomerServiceImpl;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet("/customer/*")
public class CustomerServlet extends HttpServlet {
    private CustomerService customerService = new CustomerServiceImpl();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String path = request.getPathInfo();
        
        switch (path) {
            case "/add":
                addCustomer(request, response);
                break;
            case "/update":
                updateCustomer(request, response);
                break;
            case "/delete":
                deleteCustomer(request, response);
                break;
            case "/viewOwn":
                viewOwnCustomer(request, response);
                break;
            case "/updateOwn":
                updateOwnCustomer(request, response);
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
        
        // 处理空路径或根路径，重定向到仪表板
        if (path == null || path.equals("/")) {
            response.sendRedirect(request.getContextPath() + "/customer/dashboard");
            return;
        }
        
        switch (path) {
            case "/list":
                listCustomers(request, response);
                break;
            case "/view":
                viewCustomer(request, response);
                break;
            case "/add":
                showAddForm(request, response);
                break;
            case "/edit":
                showEditForm(request, response);
                break;
            case "/delete":
                deleteCustomer(request, response);
                break;
            case "/viewOwn":
                viewOwnCustomer(request, response);
                break;
            case "/updateOwn":
                showUpdateOwnForm(request, response);
                break;
            default:
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }
    
    private void listCustomers(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null || !"admin".equals(user.getRole())) {
            request.setAttribute("error", "您没有权限访问客户列表！");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
            return;
        }
        
        int page = 1;
        int pageSize = 10;
        
        if (request.getParameter("page") != null) {
            page = Integer.parseInt(request.getParameter("page"));
        }
        
        List<Customer> customers = customerService.findByPage(page, pageSize);
        int totalCount = customerService.getTotalCount();
        int totalPages = (int) Math.ceil((double) totalCount / pageSize);
        
        request.setAttribute("customers", customers);
        request.setAttribute("currentPage", page);
        request.setAttribute("totalPages", totalPages);
        request.setAttribute("totalCount", totalCount);
        
        request.getRequestDispatcher("/admin/customer_list.jsp").forward(request, response);
    }

    private void viewCustomer(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null || (!"admin".equals(user.getRole()) && !"mechanic".equals(user.getRole()))) {
            request.setAttribute("error", "您没有权限查看客户信息！");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
            return;
        }
        
        int id = Integer.parseInt(request.getParameter("id"));
        Customer customer = customerService.findById(id);
        
        request.setAttribute("customer", customer);
        request.getRequestDispatcher("/admin/customer_view.jsp").forward(request, response);
    }

    private void showAddForm(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null || !"admin".equals(user.getRole())) {
            request.setAttribute("error", "您没有权限添加客户！");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
            return;
        }
        
        request.getRequestDispatcher("/admin/customer_add.jsp").forward(request, response);
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null || !"admin".equals(user.getRole())) {
            request.setAttribute("error", "您没有权限编辑客户信息！");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
            return;
        }
        
        int id = Integer.parseInt(request.getParameter("id"));
        Customer customer = customerService.findById(id);
        
        request.setAttribute("customer", customer);
        request.getRequestDispatcher("/admin/customer_edit.jsp").forward(request, response);
    }

    private void addCustomer(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null || !"admin".equals(user.getRole())) {
            request.setAttribute("error", "您没有权限添加客户！");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
            return;
        }
        
        String name = request.getParameter("name");
        String gender = request.getParameter("gender");
        String idCard = request.getParameter("idCard");
        String phone = request.getParameter("phone");
        String email = request.getParameter("email");
        
        Customer customer = new Customer(name, gender, idCard, phone, email);
        boolean success = customerService.addCustomer(customer);
        
        if (success) {
            response.sendRedirect(request.getContextPath() + "/customer/list");
        } else {
            request.setAttribute("error", "添加客户失败，身份证号可能已存在！");
            request.getRequestDispatcher("/admin/customer_add.jsp").forward(request, response);
        }
    }

    private void updateCustomer(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null || !"admin".equals(user.getRole())) {
            request.setAttribute("error", "您没有权限编辑客户信息！");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
            return;
        }
        
        int id = Integer.parseInt(request.getParameter("id"));
        String name = request.getParameter("name");
        String gender = request.getParameter("gender");
        String idCard = request.getParameter("idCard");
        String phone = request.getParameter("phone");
        String email = request.getParameter("email");
        
        Customer customer = customerService.findById(id);
        if (customer != null) {
            customer.setName(name);
            customer.setGender(gender);
            customer.setIdCard(idCard);
            customer.setPhone(phone);
            customer.setEmail(email);
            
            boolean success = customerService.updateCustomer(customer);
            if (success) {
                response.sendRedirect(request.getContextPath() + "/customer/list");
            } else {
                request.setAttribute("error", "更新客户信息失败！");
                request.getRequestDispatcher("/admin/customer_edit.jsp").forward(request, response);
            }
        } else {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    private void deleteCustomer(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null || !"admin".equals(user.getRole())) {
            request.setAttribute("error", "您没有权限删除客户！");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
            return;
        }
        
        int id = Integer.parseInt(request.getParameter("id"));
        boolean success = customerService.deleteCustomer(id);
        
        if (success) {
            response.sendRedirect(request.getContextPath() + "/customer/list");
        } else {
            request.setAttribute("error", "删除客户失败！");
            listCustomers(request, response);
        }
    }

    private void viewOwnCustomer(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null || !"customer".equals(user.getRole())) {
            request.setAttribute("error", "您没有权限查看自己的信息！");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
            return;
        }
        
        // 通过用户ID查找客户
        Customer customer = customerService.findByUserId(user.getId());
        if (customer == null) {
            customer = customerService.findByIdCard(user.getUsername());
        }
        
        request.setAttribute("customer", customer);
        request.getRequestDispatcher("/customer/customer_view.jsp").forward(request, response);
    }

    private void showUpdateOwnForm(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null || !"customer".equals(user.getRole())) {
            request.setAttribute("error", "您没有权限编辑自己的信息！");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
            return;
        }
        
        // 通过用户ID查找客户
        Customer customer = customerService.findByUserId(user.getId());
        if (customer == null) {
            customer = customerService.findByIdCard(user.getUsername());
        }
        
        request.setAttribute("customer", customer);
        request.getRequestDispatcher("/customer/customer_edit.jsp").forward(request, response);
    }

    private void updateOwnCustomer(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null || !"customer".equals(user.getRole())) {
            request.setAttribute("error", "您没有权限编辑自己的信息！");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
            return;
        }
        
        // 通过用户ID查找客户
        Customer customer = customerService.findByUserId(user.getId());
        if (customer == null) {
            customer = customerService.findByIdCard(user.getUsername());
        }
        
        if (customer != null) {
            String name = request.getParameter("name");
            String gender = request.getParameter("gender");
            String phone = request.getParameter("phone");
            String email = request.getParameter("email");
            
            customer.setName(name);
            customer.setGender(gender);
            customer.setPhone(phone);
            customer.setEmail(email);
            
            boolean success = customerService.updateCustomer(customer);
            if (success) {
                response.sendRedirect(request.getContextPath() + "/customer/viewOwn");
            } else {
                request.setAttribute("error", "更新客户信息失败！");
                request.getRequestDispatcher("/customer/customer_edit.jsp").forward(request, response);
            }
        } else {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }
}