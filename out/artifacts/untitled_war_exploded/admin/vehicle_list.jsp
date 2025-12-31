<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.carrepair.entity.User" %>
<%@ page import="com.carrepair.entity.Vehicle" %>
<%@ page import="com.carrepair.entity.Customer" %>
<%@ page import="java.util.List" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || (!"admin".equals(user.getRole()) && !"mechanic".equals(user.getRole()))) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
    
    List<Vehicle> vehicles = (List<Vehicle>) request.getAttribute("vehicles");
    Integer currentPage = (Integer) request.getAttribute("currentPage");
    Integer totalPages = (Integer) request.getAttribute("totalPages");
    Integer totalCount = (Integer) request.getAttribute("totalCount");
    
    if (vehicles == null) vehicles = new java.util.ArrayList<>();
    if (currentPage == null) currentPage = 1;
    if (totalPages == null) totalPages = 1;
    if (totalCount == null) totalCount = 0;
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>车辆管理 - 汽车维修管理系统</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
</head>
<body>
    <%@ include file="../header.jsp" %>
    
    <div class="container mt-5">
        <div class="row">
            <div class="col-md-12">
                <h2>车辆管理</h2>
                
                <div class="d-flex justify-content-between align-items-center mb-3">
                    <a href="${pageContext.request.contextPath}/vehicle/add" class="btn btn-primary">添加车辆</a>
                    <div>共 <%= totalCount %> 条记录</div>
                </div>
                
                <table class="table table-striped">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>车辆型号</th>
                            <th>车牌号</th>
                            <th>颜色</th>
                            <th>登记时间</th>
                            <th>所属客户</th>
                            <th>操作</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (Vehicle vehicle : vehicles) { %>
                        <tr>
                            <td><%= vehicle.getId() %></td>
                            <td><%= vehicle.getModel() %></td>
                            <td><%= vehicle.getLicensePlate() %></td>
                            <td><%= vehicle.getColor() %></td>
                            <td><%= vehicle.getRegistrationTime() != null ? vehicle.getRegistrationTime() : "" %></td>
                            <td>
                                <%
                                    Customer customer = (Customer) request.getAttribute("customer_" + vehicle.getCustomerId());
                                    if (customer != null) {
                                        out.print(customer.getName());
                                    } else {
                                        out.print("未知客户");
                                    }
                                %>
                            </td>
                            <td>
                                <a href="${pageContext.request.contextPath}/vehicle/view?id=<%= vehicle.getId() %>" class="btn btn-info btn-sm">查看</a>
                                <a href="${pageContext.request.contextPath}/vehicle/edit?id=<%= vehicle.getId() %>" class="btn btn-primary btn-sm">编辑</a>
                                <a href="javascript:if(confirm('确定要删除吗？')) location.href='${pageContext.request.contextPath}/vehicle/delete?id=<%= vehicle.getId() %>'" class="btn btn-danger btn-sm">删除</a>
                            </td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
                
                <!-- 分页 -->
                <nav aria-label="车辆列表分页">
                    <ul class="pagination justify-content-center">
                        <li class="page-item <%= currentPage <= 1 ? "disabled" : "" %>">
                            <a class="page-link" href="${pageContext.request.contextPath}/vehicle/list?page=1">首页</a>
                        </li>
                        <li class="page-item <%= currentPage <= 1 ? "disabled" : "" %>">
                            <a class="page-link" href="${pageContext.request.contextPath}/vehicle/list?page=<%= currentPage - 1 %>">上一页</a>
                        </li>
                        
                        <% 
                            int startPage = Math.max(1, currentPage - 2);
                            int endPage = Math.min(totalPages, currentPage + 2);
                        %>
                        
                        <% for (int i = startPage; i <= endPage; i++) { %>
                        <li class="page-item <%= i == currentPage ? "active" : "" %>">
                            <a class="page-link" href="${pageContext.request.contextPath}/vehicle/list?page=<%= i %>"><%= i %></a>
                        </li>
                        <% } %>
                        
                        <li class="page-item <%= currentPage >= totalPages ? "disabled" : "" %>">
                            <a class="page-link" href="${pageContext.request.contextPath}/vehicle/list?page=<%= currentPage + 1 %>">下一页</a>
                        </li>
                        <li class="page-item <%= currentPage >= totalPages ? "disabled" : "" %>">
                            <a class="page-link" href="${pageContext.request.contextPath}/vehicle/list?page=<%= totalPages %>">末页</a>
                        </li>
                    </ul>
                </nav>
            </div>
        </div>
    </div>
    
    <%@ include file="../footer.jsp" %>
</body>
</html>