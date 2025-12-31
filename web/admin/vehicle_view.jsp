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
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/@fortawesome/fontawesome-free@5.15.4/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <%@ include file="../header.jsp" %>
    
    <div class="container page-container">
        <div class="row">
            <div class="col-md-8 offset-md-2">
                <div class="page-header">
                    <h2 class="page-title"><i class="fas fa-car"></i> 车辆详情</h2>
                    <p class="page-subtitle">查看车辆详细信息</p>
                </div>
                
                <div class="card card-custom animate-fade-in">
                    <div class="card-header">
                        <i class="fas fa-car-side"></i> 车辆信息
                    </div>
                    <div class="card-body">
                        <div class="row">
                            <div class="col-md-6">
                                <div class="info-item">
                                    <label><i class="fas fa-hashtag"></i> ID</label>
                                    <p><%= vehicle.getId() %></p>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="info-item">
                                    <label><i class="fas fa-car-side"></i> 车辆型号</label>
                                    <p><strong><%= vehicle.getModel() %></strong></p>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="info-item">
                                    <label><i class="fas fa-id-badge"></i> 车牌号</label>
                                    <p><span class="badge badge-dark"><%= vehicle.getLicensePlate() %></span></p>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="info-item">
                                    <label><i class="fas fa-palette"></i> 颜色</label>
                                    <p><%= vehicle.getColor() != null ? vehicle.getColor() : "-" %></p>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="info-item">
                                    <label><i class="fas fa-calendar-alt"></i> 登记时间</label>
                                    <p><%= vehicle.getRegistrationTime() != null ? vehicle.getRegistrationTime() : "-" %></p>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="info-item">
                                    <label><i class="fas fa-user"></i> 所属客户</label>
                                    <p><%= customer != null ? customer.getName() : "未知客户" %></p>
                                </div>
                            </div>
                        </div>
                        
                        <hr>
                        <div class="text-center">
                            <a href="${pageContext.request.contextPath}/vehicle/list" class="btn btn-custom btn-secondary">
                                <i class="fas fa-arrow-left"></i> 返回列表
                            </a>
                            <% if ("admin".equals(user.getRole())) { %>
                            <a href="${pageContext.request.contextPath}/vehicle/edit?id=<%= vehicle.getId() %>" class="btn btn-custom btn-primary-custom ml-2">
                                <i class="fas fa-edit"></i> 编辑信息
                            </a>
                            <% } %>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <style>
        .info-item {
            margin-bottom: 20px;
        }
        .info-item label {
            font-weight: 600;
            color: #757575;
            font-size: 0.85rem;
            margin-bottom: 5px;
            display: block;
        }
        .info-item label i {
            color: var(--primary-color);
            margin-right: 5px;
        }
        .info-item p {
            font-size: 1rem;
            color: #212121;
            margin: 0;
        }
    </style>
    
    <%@ include file="../footer.jsp" %>
</body>
</html>