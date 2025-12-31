<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.carrepair.entity.User" %>
<%@ page import="com.carrepair.entity.Repair" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || (!"admin".equals(user.getRole()) && !"mechanic".equals(user.getRole()))) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
    
    Repair repair = (Repair) request.getAttribute("repair");
    if (repair == null) {
        response.sendRedirect(request.getContextPath() + "/repair/list");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>查看维修信息 - 汽车维修管理系统</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
</head>
<body>
    <%@ include file="../header.jsp" %>
    
    <div class="container mt-5">
        <div class="row">
            <div class="col-md-8 offset-md-2">
                <h2>查看维修信息</h2>
                
                <div class="card">
                    <div class="card-body">
                        <table class="table table-borderless">
                            <tr>
                                <th>ID:</th>
                                <td><%= repair.getId() %></td>
                            </tr>
                            <tr>
                                <th>车牌号:</th>
                                <td><%= repair.getLicensePlate() %></td>
                            </tr>
                            <tr>
                                <th>维修编号:</th>
                                <td><%= repair.getRepairId() %></td>
                            </tr>
                            <tr>
                                <th>维修状态:</th>
                                <td>
                                    <% if ("待接车".equals(repair.getStatus())) { %>
                                        <span class="badge badge-warning"><%= repair.getStatus() %></span>
                                    <% } else if ("维修中".equals(repair.getStatus())) { %>
                                        <span class="badge badge-primary"><%= repair.getStatus() %></span>
                                    <% } else if ("已完成".equals(repair.getStatus())) { %>
                                        <span class="badge badge-success"><%= repair.getStatus() %></span>
                                    <% } else { %>
                                        <span class="badge badge-secondary"><%= repair.getStatus() %></span>
                                    <% } %>
                                </td>
                            </tr>
                            <tr>
                                <th>故障描述:</th>
                                <td><%= repair.getFaultDescription() %></td>
                            </tr>
                            <tr>
                                <th>创建时间:</th>
                                <td><%= repair.getCreatedTime() != null ? repair.getCreatedTime() : "" %></td>
                            </tr>
                            <tr>
                                <th>更新时间:</th>
                                <td><%= repair.getUpdatedTime() != null ? repair.getUpdatedTime() : "" %></td>
                            </tr>
                        </table>
                        
                        <div class="mt-3">
                            <a href="${pageContext.request.contextPath}/repair/list" class="btn btn-secondary">返回列表</a>
                            <% if ("admin".equals(user.getRole())) { %>
                            <a href="${pageContext.request.contextPath}/repair/edit?id=<%= repair.getId() %>" class="btn btn-primary">编辑</a>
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