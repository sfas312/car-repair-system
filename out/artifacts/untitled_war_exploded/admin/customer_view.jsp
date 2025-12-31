<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.carrepair.entity.User" %>
<%@ page import="com.carrepair.entity.Customer" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || (!"admin".equals(user.getRole()) && !"mechanic".equals(user.getRole()))) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
    Customer customer = (Customer) request.getAttribute("customer");
    if (customer == null) {
        response.sendRedirect(request.getContextPath() + "/customer/list");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>查看客户 - 汽车维修管理系统</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
</head>
<body>
    <%@ include file="../header.jsp" %>
    
    <div class="container mt-5">
        <div class="row">
            <div class="col-md-8 offset-md-2">
                <h2>查看客户信息</h2>
                
                <div class="card">
                    <div class="card-body">
                        <table class="table table-borderless">
                            <tr>
                                <th>ID:</th>
                                <td><%= customer.getId() %></td>
                            </tr>
                            <tr>
                                <th>姓名:</th>
                                <td><%= customer.getName() %></td>
                            </tr>
                            <tr>
                                <th>性别:</th>
                                <td><%= customer.getGender() %></td>
                            </tr>
                            <tr>
                                <th>身份证号:</th>
                                <td><%= customer.getIdCard() %></td>
                            </tr>
                            <tr>
                                <th>联系方式:</th>
                                <td><%= customer.getPhone() %></td>
                            </tr>
                            <tr>
                                <th>邮箱:</th>
                                <td><%= customer.getEmail() %></td>
                            </tr>
                            <tr>
                                <th>创建时间:</th>
                                <td><%= customer.getCreatedTime() != null ? customer.getCreatedTime() : "" %></td>
                            </tr>
                        </table>
                        <div class="mt-3">
                            <a href="${pageContext.request.contextPath}/customer/list" class="btn btn-secondary">返回列表</a>
                            <% if ("admin".equals(user.getRole())) { %>
                            <a href="${pageContext.request.contextPath}/customer/edit?id=<%= customer.getId() %>" class="btn btn-primary">编辑</a>
                            <% } %>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <%@ include file="../footer.jsp" %>
</body>
</html>