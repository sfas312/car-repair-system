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
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/@fortawesome/fontawesome-free@5.15.4/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <%@ include file="../header.jsp" %>
    
    <div class="container page-container">
        <div class="row">
            <div class="col-md-8 offset-md-2">
                <div class="page-header">
                    <h2 class="page-title"><i class="fas fa-user"></i> 客户详情</h2>
                    <p class="page-subtitle">查看客户详细信息</p>
                </div>
                
                <div class="card card-custom animate-fade-in">
                    <div class="card-header">
                        <i class="fas fa-id-card"></i> 客户信息
                    </div>
                    <div class="card-body">
                        <div class="row">
                            <div class="col-md-6">
                                <div class="info-item">
                                    <label><i class="fas fa-hashtag"></i> ID</label>
                                    <p><%= customer.getId() %></p>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="info-item">
                                    <label><i class="fas fa-user"></i> 姓名</label>
                                    <p><strong><%= customer.getName() %></strong></p>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="info-item">
                                    <label><i class="fas fa-venus-mars"></i> 性别</label>
                                    <p><span class="badge badge-<%= "男".equals(customer.getGender()) ? "primary" : "danger" %>"><%= customer.getGender() %></span></p>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="info-item">
                                    <label><i class="fas fa-id-card"></i> 身份证号</label>
                                    <p><%= customer.getIdCard() %></p>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="info-item">
                                    <label><i class="fas fa-phone"></i> 联系方式</label>
                                    <p><%= customer.getPhone() != null ? customer.getPhone() : "-" %></p>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="info-item">
                                    <label><i class="fas fa-envelope"></i> 邮箱</label>
                                    <p><%= customer.getEmail() != null ? customer.getEmail() : "-" %></p>
                                </div>
                            </div>
                            <div class="col-md-12">
                                <div class="info-item">
                                    <label><i class="fas fa-clock"></i> 创建时间</label>
                                    <p><%= customer.getCreatedTime() != null ? customer.getCreatedTime() : "-" %></p>
                                </div>
                            </div>
                        </div>
                        
                        <hr>
                        <div class="text-center">
                            <a href="${pageContext.request.contextPath}/customer/list" class="btn btn-custom btn-secondary">
                                <i class="fas fa-arrow-left"></i> 返回列表
                            </a>
                            <% if ("admin".equals(user.getRole())) { %>
                            <a href="${pageContext.request.contextPath}/customer/edit?id=<%= customer.getId() %>" class="btn btn-custom btn-primary-custom ml-2">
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