package com.carrepair.filter;

import javax.servlet.*;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

/**
 * 身份认证和权限控制过滤器
 * 启用权限控制
 */
@WebFilter("/*")
public class AuthFilter implements Filter {

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
        // 初始化过滤器
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        
        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;
        String uri = httpRequest.getRequestURI();
        String contextPath = httpRequest.getContextPath();
        String path = uri.substring(contextPath.length());
        
        // 打印调试信息（可以在 Tomcat 日志中查看）
        System.out.println("AuthFilter - URI: " + uri + ", ContextPath: " + contextPath + ", Path: " + path);
        
        // 不需要权限验证的路径
        if (isPublicPath(path)) {
            chain.doFilter(request, response);
            return;
        }
        
        // 检查用户是否已登录
        HttpSession session = httpRequest.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            // 未登录，重定向到登录页面
            httpResponse.sendRedirect(httpRequest.getContextPath() + "/login");
            return;
        }
        
        // 检查权限
        String role = (String) session.getAttribute("role");
        if (!hasPermission(path, role)) {
            // 没有权限，跳转到错误页面
            request.setAttribute("error", "您没有权限访问此页面！");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
            return;
        }
        
        chain.doFilter(request, response);
    }

    /**
     * 判断是否为公共路径（不需要登录验证）
     */
    private boolean isPublicPath(String path) {
        return path.equals("/") ||
               path.equals("/index.jsp") ||
               path.startsWith("/login") || 
               path.startsWith("/logout") || 
               path.endsWith(".css") || 
               path.endsWith(".js") || 
               path.endsWith(".png") || 
               path.endsWith(".jpg") || 
               path.endsWith(".jpeg") || 
               path.endsWith(".gif") ||
               path.endsWith(".ico") ||
               path.endsWith(".woff") ||
               path.endsWith(".woff2") ||
               path.endsWith(".ttf") ||
               path.endsWith(".svg");
    }

    /**
     * 根据路径和角色判断权限
     */
    private boolean hasPermission(String path, String role) {
        // 管理员可以访问所有路径
        if ("admin".equals(role)) {
            return true;
        }
        
        // 客户只能访问自己的相关页面
        if ("customer".equals(role)) {
            return path.startsWith("/customer/") || 
                   path.equals("/customer") ||
                   path.startsWith("/feedback/") ||
                   path.startsWith("/vehicle/");
        }
        
        // 维修人员可以访问部分管理功能
        if ("mechanic".equals(role)) {
            return path.startsWith("/mechanic/") ||
                   path.equals("/mechanic") ||
                   path.startsWith("/vehicle/") || 
                   path.startsWith("/repair/") || 
                   path.startsWith("/repairOrder/") || 
                   path.startsWith("/parts/");
        }
        
        return false;
    }

    @Override
    public void destroy() {
        // 销毁过滤器
    }
}