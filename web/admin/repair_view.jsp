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
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/@fortawesome/fontawesome-free@5.15.4/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <%@ include file="../header.jsp" %>
    
    <div class="container page-container">
        <div class="row">
            <div class="col-md-8 offset-md-2">
                <div class="page-header">
                    <h2 class="page-title"><i class="fas fa-wrench"></i> 维修详情</h2>
                    <p class="page-subtitle">查看维修记录详细信息</p>
                </div>
                
                <div class="card card-custom animate-fade-in">
                    <div class="card-header">
                        <i class="fas fa-clipboard-list"></i> 维修信息
                    </div>
                    <div class="card-body">
                        <div class="row">
                            <div class="col-md-6">
                                <div class="info-item">
                                    <label><i class="fas fa-hashtag"></i> ID</label>
                                    <p><%= repair.getId() %></p>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="info-item">
                                    <label><i class="fas fa-id-badge"></i> 车牌号</label>
                                    <p><span class="badge badge-dark"><%= repair.getLicensePlate() %></span></p>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="info-item">
                                    <label><i class="fas fa-tools"></i> 维修编号</label>
                                    <p><strong><%= repair.getRepairId() %></strong></p>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="info-item">
                                    <label><i class="fas fa-tasks"></i> 维修状态</label>
                                    <p>
                                        <% if ("待接车".equals(repair.getStatus())) { %>
                                            <span class="status-badge status-pending"><%= repair.getStatus() %></span>
                                        <% } else if ("维修中".equals(repair.getStatus())) { %>
                                            <span class="status-badge status-progress"><%= repair.getStatus() %></span>
                                        <% } else if ("已完成".equals(repair.getStatus())) { %>
                                            <span class="status-badge status-completed"><%= repair.getStatus() %></span>
                                        <% } else { %>
                                            <span class="status-badge status-cancelled"><%= repair.getStatus() %></span>
                                        <% } %>
                                    </p>
                                </div>
                            </div>
                            <div class="col-md-12">
                                <div class="info-item">
                                    <label><i class="fas fa-exclamation-triangle"></i> 故障描述</label>
                                    <p><%= repair.getFaultDescription() %></p>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="info-item">
                                    <label><i class="fas fa-calendar-plus"></i> 创建时间</label>
                                    <p><%= repair.getCreatedTime() != null ? repair.getCreatedTime() : "-" %></p>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="info-item">
                                    <label><i class="fas fa-calendar-check"></i> 更新时间</label>
                                    <p><%= repair.getUpdatedTime() != null ? repair.getUpdatedTime() : "-" %></p>
                                </div>
                            </div>
                        </div>
                        
                        <hr>
                        <div class="text-center">
                            <a href="${pageContext.request.contextPath}/repair/list" class="btn btn-custom btn-secondary">
                                <i class="fas fa-arrow-left"></i> 返回列表
                            </a>
                            <% if ("admin".equals(user.getRole())) { %>
                            <a href="${pageContext.request.contextPath}/repair/edit?id=<%= repair.getId() %>" class="btn btn-custom btn-primary-custom ml-2">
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
        .info-item { margin-bottom: 20px; }
        .info-item label { font-weight: 600; color: #757575; font-size: 0.85rem; margin-bottom: 5px; display: block; }
        .info-item label i { color: var(--primary-color); margin-right: 5px; }
        .info-item p { font-size: 1rem; color: #212121; margin: 0; }
    </style>
    
    <%@ include file="../footer.jsp" %>
</body>
</html>