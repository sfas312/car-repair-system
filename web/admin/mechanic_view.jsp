<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.carrepair.entity.User" %>
<%@ page import="com.carrepair.entity.Mechanic" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || !"admin".equals(user.getRole())) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
    
    Mechanic mechanic = (Mechanic) request.getAttribute("mechanic");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>查看维修人员 - 汽车维修管理系统</title>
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
                    <h2 class="page-title"><i class="fas fa-user-cog"></i> 维修人员详情</h2>
                    <p class="page-subtitle">查看维修人员详细信息</p>
                </div>
                
                <% if (mechanic != null) { %>
                <div class="card card-custom animate-fade-in">
                    <div class="card-header">
                        <i class="fas fa-id-card"></i> 人员信息
                    </div>
                    <div class="card-body">
                        <div class="row">
                            <div class="col-md-6">
                                <div class="info-item">
                                    <label><i class="fas fa-hashtag"></i> ID</label>
                                    <p><%= mechanic.getId() %></p>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="info-item">
                                    <label><i class="fas fa-id-badge"></i> 工号</label>
                                    <p><span class="badge badge-primary"><%= mechanic.getEmployeeId() %></span></p>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="info-item">
                                    <label><i class="fas fa-user"></i> 姓名</label>
                                    <p><strong><%= mechanic.getName() %></strong></p>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="info-item">
                                    <label><i class="fas fa-venus-mars"></i> 性别</label>
                                    <p><span class="badge badge-<%= "男".equals(mechanic.getGender()) ? "primary" : "danger" %>"><%= mechanic.getGender() %></span></p>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="info-item">
                                    <label><i class="fas fa-id-card"></i> 身份证号</label>
                                    <p><%= mechanic.getIdCard() %></p>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="info-item">
                                    <label><i class="fas fa-briefcase"></i> 工龄</label>
                                    <p><span class="badge badge-success"><%= mechanic.getExperienceYears() %> 年</span></p>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="info-item">
                                    <label><i class="fas fa-phone"></i> 联系方式</label>
                                    <p><%= mechanic.getPhone() != null ? mechanic.getPhone() : "-" %></p>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="info-item">
                                    <label><i class="fas fa-clock"></i> 创建时间</label>
                                    <p><%= mechanic.getCreatedTime() != null ? mechanic.getCreatedTime() : "-" %></p>
                                </div>
                            </div>
                        </div>
                        
                        <hr>
                        <div class="text-center">
                            <a href="${pageContext.request.contextPath}/mechanic/list" class="btn btn-custom btn-secondary">
                                <i class="fas fa-arrow-left"></i> 返回列表
                            </a>
                            <a href="${pageContext.request.contextPath}/mechanic/edit?id=<%= mechanic.getId() %>" class="btn btn-custom btn-primary-custom ml-2">
                                <i class="fas fa-edit"></i> 编辑信息
                            </a>
                        </div>
                    </div>
                </div>
                <% } else { %>
                <div class="alert alert-warning">
                    <i class="fas fa-exclamation-triangle"></i> 未找到维修人员信息
                </div>
                <a href="${pageContext.request.contextPath}/mechanic/list" class="btn btn-custom btn-secondary">
                    <i class="fas fa-arrow-left"></i> 返回列表
                </a>
                <% } %>
            </div>
        </div>
    </div>
    
    <style>
        .info-item { margin-bottom: 20px; }
        .info-item label { font-weight: 600; color: #757575; font-size: 0.85rem; margin-bottom: 5px; display: block; }
        .info-item label i { color: var(--primary-color); margin-right: 5px; }
        .info-item p { font-size: 1rem; color: #212121; margin: 0; }
    </style>
    
    <%@ include file="../footer.jsp" %>
</body>
</html>
