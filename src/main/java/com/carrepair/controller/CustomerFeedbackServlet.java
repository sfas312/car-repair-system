package com.carrepair.controller;

import com.carrepair.entity.Customer;
import com.carrepair.entity.CustomerFeedback;
import com.carrepair.entity.User;
import com.carrepair.service.CustomerFeedbackService;
import com.carrepair.service.CustomerService;
import com.carrepair.service.impl.CustomerFeedbackServiceImpl;
import com.carrepair.service.impl.CustomerServiceImpl;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/feedback/*")
public class CustomerFeedbackServlet extends HttpServlet {
    private CustomerFeedbackService customerFeedbackService = new CustomerFeedbackServiceImpl();
    private CustomerService customerService = new CustomerServiceImpl();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String path = request.getPathInfo();
        
        switch (path) {
            case "/add":
                addFeedback(request, response);
                break;
            case "/update":
                updateFeedback(request, response);
                break;
            case "/delete":
                deleteFeedback(request, response);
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
            response.sendRedirect(request.getContextPath() + "/feedback/list");
            return;
        }
        
        switch (path) {
            case "/list":
                listFeedbacks(request, response);
                break;
            case "/view":
                viewFeedback(request, response);
                break;
            case "/viewOwn":
                viewOwnFeedback(request, response);
                break;
            case "/add":
                showAddForm(request, response);
                break;
            case "/edit":
                showEditForm(request, response);
                break;
            case "/delete":
                deleteFeedback(request, response);
                break;
            case "/deleteOwn":
                deleteOwnFeedback(request, response);
                break;
            case "/my":
                listMyFeedbacks(request, response);
                break;
            default:
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    private void listFeedbacks(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        
        if (user == null || !"admin".equals(user.getRole())) {
            request.setAttribute("error", "您没有权限访问客户反馈列表！");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
            return;
        }
        
        int page = 1;
        int pageSize = 10;
        
        if (request.getParameter("page") != null) {
            page = Integer.parseInt(request.getParameter("page"));
        }
        
        List<CustomerFeedback> feedbacks = customerFeedbackService.findByPage(page, pageSize);
        int totalCount = customerFeedbackService.getTotalCount();
        int totalPages = (int) Math.ceil((double) totalCount / pageSize);
        
        // 计算平均满意度评分
        double avgSatisfaction = customerFeedbackService.getAverageSatisfactionScore();
        
        request.setAttribute("feedbacks", feedbacks);
        request.setAttribute("currentPage", page);
        request.setAttribute("totalPages", totalPages);
        request.setAttribute("totalCount", totalCount);
        request.setAttribute("avgSatisfaction", avgSatisfaction);
        
        request.getRequestDispatcher("/admin/feedback_list.jsp").forward(request, response);
    }

    private void listMyFeedbacks(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        
        if (user == null || !"customer".equals(user.getRole())) {
            request.setAttribute("error", "您没有权限查看自己的反馈！");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
            return;
        }
        
        // 获取当前客户信息（通过用户ID查找）
        Customer currentCustomer = customerService.findByUserId(user.getId());
        if (currentCustomer == null) {
            currentCustomer = customerService.findByIdCard(user.getUsername());
        }
        
        if (currentCustomer != null) {
            List<CustomerFeedback> feedbacks = customerFeedbackService.findByCustomerId(currentCustomer.getId());
            request.setAttribute("feedbacks", feedbacks);
            request.getRequestDispatcher("/customer/feedback_list.jsp").forward(request, response);
        } else {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    private void viewFeedback(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        
        if (user == null || !"admin".equals(user.getRole())) {
            request.setAttribute("error", "您没有权限查看客户反馈！");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
            return;
        }
        
        int id = Integer.parseInt(request.getParameter("id"));
        CustomerFeedback feedback = customerFeedbackService.findById(id);
        
        if (feedback != null) {
            // 获取客户信息
            Customer customer = customerService.findById(feedback.getCustomerId());
            request.setAttribute("feedback", feedback);
            request.setAttribute("customer", customer);
            request.getRequestDispatcher("/admin/feedback_view.jsp").forward(request, response);
        } else {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }
    
    private void viewOwnFeedback(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        
        if (user == null || !"customer".equals(user.getRole())) {
            request.setAttribute("error", "您没有权限查看反馈！");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
            return;
        }
        
        int id = Integer.parseInt(request.getParameter("id"));
        CustomerFeedback feedback = customerFeedbackService.findById(id);
        
        // 确保客户只能查看自己的反馈
        Customer currentCustomer = customerService.findByUserId(user.getId());
        if (currentCustomer == null) {
            currentCustomer = customerService.findByIdCard(user.getUsername());
        }
        if (feedback != null && currentCustomer != null && feedback.getCustomerId() == currentCustomer.getId()) {
            request.setAttribute("feedback", feedback);
            request.getRequestDispatcher("/customer/feedback_view.jsp").forward(request, response);
        } else {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }
    
    private void showAddForm(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        
        if (user == null || !"customer".equals(user.getRole())) {
            request.setAttribute("error", "您没有权限添加反馈！");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
            return;
        }
        
        request.getRequestDispatcher("/customer/feedback_add.jsp").forward(request, response);
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        
        if (user == null || !"admin".equals(user.getRole())) {
            request.setAttribute("error", "您没有权限编辑客户反馈！");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
            return;
        }
        
        int id = Integer.parseInt(request.getParameter("id"));
        CustomerFeedback feedback = customerFeedbackService.findById(id);
        
        request.setAttribute("feedback", feedback);
        request.getRequestDispatcher("/admin/feedback_edit.jsp").forward(request, response);
    }

    private void addFeedback(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        
        if (user == null || !"customer".equals(user.getRole())) {
            request.setAttribute("error", "您没有权限添加反馈！");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
            return;
        }
        
        // 获取当前客户信息（通过用户ID查找）
        Customer currentCustomer = customerService.findByUserId(user.getId());
        if (currentCustomer == null) {
            currentCustomer = customerService.findByIdCard(user.getUsername());
        }
        
        if (currentCustomer != null) {
            String message = request.getParameter("message");
            int satisfactionScore = Integer.parseInt(request.getParameter("satisfactionScore"));
            
            CustomerFeedback feedback = new CustomerFeedback(currentCustomer.getId(), message, satisfactionScore);
            boolean success = customerFeedbackService.addFeedback(feedback);
            
            if (success) {
                response.sendRedirect(request.getContextPath() + "/feedback/my");
            } else {
                request.setAttribute("error", "添加反馈失败！");
                request.getRequestDispatcher("/customer/feedback_add.jsp").forward(request, response);
            }
        } else {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    private void updateFeedback(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        
        if (user == null || !"admin".equals(user.getRole())) {
            request.setAttribute("error", "您没有权限编辑客户反馈！");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
            return;
        }
        
        int id = Integer.parseInt(request.getParameter("id"));
        String message = request.getParameter("message");
        int satisfactionScore = Integer.parseInt(request.getParameter("satisfactionScore"));
        
        CustomerFeedback feedback = customerFeedbackService.findById(id);
        if (feedback != null) {
            feedback.setMessage(message);
            feedback.setSatisfactionScore(satisfactionScore);
            
            boolean success = customerFeedbackService.updateFeedback(feedback);
            if (success) {
                response.sendRedirect(request.getContextPath() + "/feedback/list");
            } else {
                request.setAttribute("error", "更新反馈失败！");
                request.getRequestDispatcher("/admin/feedback_edit.jsp").forward(request, response);
            }
        } else {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    private void deleteFeedback(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        
        if (user == null || !"admin".equals(user.getRole())) {
            request.setAttribute("error", "您没有权限删除客户反馈！");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
            return;
        }
        
        int id = Integer.parseInt(request.getParameter("id"));
        boolean success = customerFeedbackService.deleteFeedback(id);
        
        if (success) {
            response.sendRedirect(request.getContextPath() + "/feedback/list");
        } else {
            request.setAttribute("error", "删除反馈失败！");
            listFeedbacks(request, response);
        }
    }
    
    private void deleteOwnFeedback(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        
        if (user == null || !"customer".equals(user.getRole())) {
            request.setAttribute("error", "您没有权限删除反馈！");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
            return;
        }
        
        int id = Integer.parseInt(request.getParameter("id"));
        CustomerFeedback feedback = customerFeedbackService.findById(id);
        
        // 确保客户只能删除自己的反馈
        Customer currentCustomer = customerService.findByUserId(user.getId());
        if (currentCustomer == null) {
            currentCustomer = customerService.findByIdCard(user.getUsername());
        }
        if (feedback != null && currentCustomer != null && feedback.getCustomerId() == currentCustomer.getId()) {
            boolean success = customerFeedbackService.deleteFeedback(id);
            if (success) {
                response.sendRedirect(request.getContextPath() + "/feedback/my");
            } else {
                request.setAttribute("error", "删除反馈失败！");
                listMyFeedbacks(request, response);
            }
        } else {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }
}