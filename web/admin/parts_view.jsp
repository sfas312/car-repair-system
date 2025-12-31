<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.carrepair.entity.User" %>
<%@ page import="com.carrepair.entity.PartsInventory" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || (!"admin".equals(user.getRole()) && !"mechanic".equals(user.getRole()))) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
    
    PartsInventory part = (PartsInventory) request.getAttribute("part");
    if (part == null) {
        response.sendRedirect(request.getContextPath() + "/parts/list");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>查看零件 - 汽车维修管理系统</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
</head>
<body>
    <%@ include file="../header.jsp" %>
    
    <div class="container mt-5">
        <div class="row">
            <div class="col-md-8 offset-md-2">
                <h2>查看零件信息</h2>
                
                <div class="card">
                    <div class="card-body">
                        <table class="table table-borderless">
                            <tr>
                                <th>ID:</th>
                                <td><%= part.getId() %></td>
                            </tr>
                            <tr>
                                <th>零件编号:</th>
                                <td><%= part.getPartNumber() %></td>
                            </tr>
                            <tr>
                                <th>零件名称:</th>
                                <td><%= part.getPartName() %></td>
                            </tr>
                            <tr>
                                <th>剩余数量:</th>
                                <td><%= part.getRemainingQuantity() %></td>
                            </tr>
                            <tr>
                                <th>分类:</th>
                                <td><%= part.getCategory() %></td>
                            </tr>
                            <tr>
                                <th>简介:</th>
                                <td><%= part.getDescription() %></td>
                            </tr>
                            <tr>
                                <th>创建时间:</th>
                                <td><%= part.getCreatedTime() != null ? part.getCreatedTime() : "" %></td>
                            </tr>
                        </table>
                        
                        <div class="mt-3">
                            <a href="${pageContext.request.contextPath}/parts/list" class="btn btn-secondary">返回列表</a>
                            <% if ("admin".equals(user.getRole())) { %>
                            <a href="${pageContext.request.contextPath}/parts/edit?id=<%= part.getId() %>" class="btn btn-primary">编辑</a>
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