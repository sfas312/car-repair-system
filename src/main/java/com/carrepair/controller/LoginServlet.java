package com.carrepair.controller;

import com.carrepair.entity.User;
import com.carrepair.service.UserService;
import com.carrepair.service.impl.UserServiceImpl;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    private UserService userService = new UserServiceImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.getRequestDispatcher("/login.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        
        User user = userService.login(username, password);
        
        if (user != null) {
            HttpSession session = request.getSession();
            session.setAttribute("user", user);
            session.setAttribute("username", username);
            session.setAttribute("role", user.getRole());
            
            // 根据用户角色跳转到不同页面
            String role = user.getRole();
            System.out.println("User logged in - Username: " + username + ", Role: " + role);
            
            if ("admin".equals(role)) {
                response.sendRedirect(request.getContextPath() + "/admin/index.jsp");
            } else if ("mechanic".equals(role)) {
                response.sendRedirect(request.getContextPath() + "/mechanic/index.jsp");
            } else if ("customer".equals(role)) {
                // 跳转到客户仪表板
                response.sendRedirect(request.getContextPath() + "/customer/dashboard");
            } else {
                response.sendRedirect(request.getContextPath() + "/index.jsp");
            }
        } else {
            // 添加更详细的错误信息
            request.setAttribute("error", "用户名或密码错误！请检查输入是否正确。");
            request.getRequestDispatcher("/login.jsp").forward(request, response);
        }
    }
}