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
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>车辆管理 - 汽车维修管理系统</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <%@ include file="../header.jsp" %>
    
    <div class="container page-container">
        <div class="page-header">
            <div class="d-flex justify-content-between align-items-center flex-wrap">
                <div>
                    <h2 class="page-title">
                        <i class="fas fa-car"></i> 车辆管理
                    </h2>
                    <p class="page-subtitle">共 <strong><%= totalCount %></strong> 条记录</p>
                </div>
                <a href="${pageContext.request.contextPath}/vehicle/add" class="btn btn-custom btn-success-custom">
                    <i class="fas fa-plus"></i> 添加车辆
                </a>
            </div>
        </div>
        
        <div class="card-custom animate-fade-in">
            <div class="table-responsive">
                <table class="table table-custom mb-0">
                    <thead>
                        <tr>
                            <th><i class="fas fa-hashtag"></i> ID</th>
                            <th><i class="fas fa-car-side"></i> 车辆型号</th>
                            <th><i class="fas fa-id-badge"></i> 车牌号</th>
                            <th><i class="fas fa-palette"></i> 颜色</th>
                            <th><i class="fas fa-calendar"></i> 登记时间</th>
                            <th><i class="fas fa-user"></i> 所属客户</th>
                            <th><i class="fas fa-cog"></i> 操作</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% if (vehicles.isEmpty()) { %>
                        <tr>
                            <td colspan="7">
                                <div class="empty-state">
                                    <i class="fas fa-car"></i>
                                    <h5>暂无数据</h5>
                                    <p>还没有车辆信息，点击上方按钮添加</p>
                                </div>
                            </td>
                        </tr>
                        <% } else { %>
                        <% for (Vehicle vehicle : vehicles) { %>
                        <tr>
                            <td><span class="badge badge-secondary"><%= vehicle.getId() %></span></td>
                            <td><strong><%= vehicle.getModel() %></strong></td>
                            <td><span class="badge badge-info"><i class="fas fa-id-badge"></i> <%= vehicle.getLicensePlate() %></span></td>
                            <td>
                                <span class="badge" style="background-color: <%= getColorCode(vehicle.getColor()) %>; color: #fff;">
                                    <%= vehicle.getColor() %>
                                </span>
                            </td>
                            <td><%= vehicle.getRegistrationTime() != null ? vehicle.getRegistrationTime() : "-" %></td>
                            <td>
                                <%
                                    Customer customer = (Customer) request.getAttribute("customer_" + vehicle.getCustomerId());
                                    if (customer != null) {
                                        out.print("<i class='fas fa-user text-primary'></i> " + customer.getName());
                                    } else {
                                        out.print("<span class='text-muted'>未知客户</span>");
                                    }
                                %>
                            </td>
                            <td>
                                <div class="btn-action-group">
                                    <a href="${pageContext.request.contextPath}/vehicle/view?id=<%= vehicle.getId() %>" 
                                       class="btn btn-action view" title="查看">
                                        <i class="fas fa-eye"></i>
                                    </a>
                                    <a href="${pageContext.request.contextPath}/vehicle/edit?id=<%= vehicle.getId() %>" 
                                       class="btn btn-action edit" title="编辑">
                                        <i class="fas fa-edit"></i>
                                    </a>
                                    <a href="javascript:if(confirm('确定要删除该车辆吗？')) location.href='${pageContext.request.contextPath}/vehicle/delete?id=<%= vehicle.getId() %>'" 
                                       class="btn btn-action delete" title="删除">
                                        <i class="fas fa-trash"></i>
                                    </a>
                                </div>
                            </td>
                        </tr>
                        <% } %>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>
        
        <!-- 分页 -->
        <% if (totalPages > 1) { %>
        <nav aria-label="车辆列表分页" class="mt-4">
            <ul class="pagination justify-content-center">
                <li class="page-item <%= currentPage <= 1 ? "disabled" : "" %>">
                    <a class="page-link" href="${pageContext.request.contextPath}/vehicle/list?page=1"><i class="fas fa-angle-double-left"></i></a>
                </li>
                <li class="page-item <%= currentPage <= 1 ? "disabled" : "" %>">
                    <a class="page-link" href="${pageContext.request.contextPath}/vehicle/list?page=<%= currentPage - 1 %>"><i class="fas fa-angle-left"></i></a>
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
                    <a class="page-link" href="${pageContext.request.contextPath}/vehicle/list?page=<%= currentPage + 1 %>"><i class="fas fa-angle-right"></i></a>
                </li>
                <li class="page-item <%= currentPage >= totalPages ? "disabled" : "" %>">
                    <a class="page-link" href="${pageContext.request.contextPath}/vehicle/list?page=<%= totalPages %>"><i class="fas fa-angle-double-right"></i></a>
                </li>
            </ul>
        </nav>
        <% } %>
    </div>
    
    <%@ include file="../footer.jsp" %>
    
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
<%!
    private String getColorCode(String color) {
        if (color == null) return "#6c757d";
        switch (color) {
            case "红色": case "红": return "#dc3545";
            case "蓝色": case "蓝": return "#007bff";
            case "白色": case "白": return "#6c757d";
            case "黑色": case "黑": return "#343a40";
            case "银色": case "银": return "#adb5bd";
            case "灰色": case "灰": return "#6c757d";
            case "绿色": case "绿": return "#28a745";
            case "黄色": case "黄": return "#ffc107";
            default: return "#6c757d";
        }
    }
%>