<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.carrepair.entity.User" %>
<%@ page import="com.carrepair.entity.CustomerFeedback" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || (!"admin".equals(user.getRole()) && !"customer".equals(user.getRole()))) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
    
    CustomerFeedback feedback = (CustomerFeedback) request.getAttribute("feedback");
    if (feedback == null) {
        response.sendRedirect(request.getContextPath() + "/feedback/list");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>查看反馈 - 汽车维修管理系统</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
</head>
<body>
    <%@ include file="../header.jsp" %>
    
    <div class="container mt-5">
        <div class="row">
            <div class="col-md-8 offset-md-2">
                <h2>查看反馈</h2>
                
                <div class="card">
                    <div class="card-body">
                        <h5 class="card-title">反馈详情</h5>
                        <table class="table table-borderless">
                            <tr>
                                <td width="20%"><strong>ID:</strong></td>
                                <td><%= feedback.getId() %></td>
                            </tr>
                            <tr>
                                <td><strong>客户ID:</strong></td>
                                <td><%= feedback.getCustomerId() %></td>
                            </tr>
                            <tr>
                                <td><strong>留言内容:</strong></td>
                                <td><%= feedback.getMessage() != null ? feedback.getMessage() : "无" %></td>
                            </tr>
                            <tr>
                                <td><strong>满意度:</strong></td>
                                <td>
                                    <% for (int i = 1; i <= 5; i++) { %>
                                        <% if (i <= feedback.getSatisfactionScore()) { %>
                                            <span class="text-warning">&#9733;</span>
                                        <% } else { %>
                                            <span class="text-muted">&#9734;</span>
                                        <% } %>
                                    <% } %>
                                    (<%= feedback.getSatisfactionScore() %>/5)
                                </td>
                            </tr>
                            <tr>
                                <td><strong>创建时间:</strong></td>
                                <td><%= feedback.getCreatedTime() != null ? feedback.getCreatedTime() : "无" %></td>
                            </tr>
                        </table>
                    </div>
                </div>
                
                <div class="mt-3">
                    <a href="${pageContext.request.contextPath}/feedback/list" class="btn btn-secondary">返回列表</a>
                    <% if ("admin".equals(user.getRole())) { %>
                    <a href="${pageContext.request.contextPath}/feedback/edit?id=<%= feedback.getId() %>" class="btn btn-primary">编辑</a>
                    <a href="javascript:if(confirm('确定要删除吗？')) location.href='${pageContext.request.contextPath}/feedback/delete?id=<%= feedback.getId() %>'" class="btn btn-danger">删除</a>
                    <% } %>
                </div>
            </div>
        </div>
    </div>
    
    <%@ include file="../footer.jsp" %>
</body>
</html>