<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.carrepair.entity.User" %>
<%@ page import="com.carrepair.entity.Vehicle" %>
<%@ page import="com.carrepair.entity.Customer" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || (!"admin".equals(user.getRole()) && !"mechanic".equals(user.getRole()))) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
    
    Vehicle vehicle = (Vehicle) request.getAttribute("vehicle");
    Customer customer = (Customer) request.getAttribute("customer");
    if (vehicle == null) {
        response.sendRedirect(request.getContextPath() + "/vehicle/list");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>查看车辆 - 汽车维修管理系统</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
</head>
<body>
    <%@ include file="../header.jsp" %>
    
    <div class="container mt-5">
        <div class="row">
            <div class="col-md-8 offset-md-2">
                <h2>查看车辆信息</h2>
                
                <div class="card">
                    <div class="card-body">
                        <table class="table table-borderless">
                            <tr>
                                <th>ID:</th>
                                <td><%= vehicle.getId() %></td>
                            </tr>
                            <tr>
                                <th>车辆型号:</th>
                                <td><%= vehicle.getModel() %></td>
                            </tr>
                            <tr>
                                <th>车牌号:</th>
                                <td><%= vehicle.getLicensePlate() %></td>
                            </tr>
                            <tr>
                                <th>颜色:</th>
                                <td><%= vehicle.getColor() %></td>
                            </tr>
                            <tr>
                                <th>登记时间:</th>
                                <td><%= vehicle.getRegistrationTime() != null ? vehicle.getRegistrationTime() : "" %></td>
                            </tr>
                            <tr>
                                <th>所属客户:</th>
                                <td><%= customer != null ? customer.getName() : "未知客户" %></td>
                            </tr>
                        </table>
                        
                        <div class="mt-3">
                            <a href="${pageContext.request.contextPath}/vehicle/list" class="btn btn-secondary">返回列表</a>
                            <% if ("admin".equals(user.getRole())) { %>
                            <a href="${pageContext.request.contextPath}/vehicle/edit?id=<%= vehicle.getId() %>" class="btn btn-primary">编辑</a>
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