package com.carrepair.controller.base;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

public class BaseController extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }

    protected String getParameter(HttpServletRequest request, String paramName) {
        String value = request.getParameter(paramName);
        return value != null ? value.trim() : null;
    }

    protected int getIntParameter(HttpServletRequest request, String paramName, int defaultValue) {
        String value = getParameter(request, paramName);
        if (value != null && !value.isEmpty()) {
            try {
                return Integer.parseInt(value);
            } catch (NumberFormatException e) {
                return defaultValue;
            }
        }
        return defaultValue;
    }

    protected double getDoubleParameter(HttpServletRequest request, String paramName, double defaultValue) {
        String value = getParameter(request, paramName);
        if (value != null && !value.isEmpty()) {
            try {
                return Double.parseDouble(value);
            } catch (NumberFormatException e) {
                return defaultValue;
            }
        }
        return defaultValue;
    }

    protected boolean checkLogin(HttpSession session) {
        return session.getAttribute("user") != null;
    }

    protected String getUserRole(HttpSession session) {
        Object userObj = session.getAttribute("user");
        if (userObj != null) {
            // 假设User对象有getRole方法
            try {
                return (String) userObj.getClass().getMethod("getRole").invoke(userObj);
            } catch (Exception e) {
                return null;
            }
        }
        return null;
    }

    protected void sendJsonResponse(HttpServletResponse response, String json) throws IOException {
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        response.getWriter().write(json);
    }
}