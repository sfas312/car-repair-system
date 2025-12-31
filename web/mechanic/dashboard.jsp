<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.carrepair.entity.User" %>
<%@ page import="java.util.Map" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || !"mechanic".equals(user.getRole())) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
    
    // 获取统计数据（维修人员相关的）
    Integer totalVehicles = (Integer) request.getAttribute("totalVehicles");
    Integer totalRepairs = (Integer) request.getAttribute("totalRepairs");
    Integer totalOrders = (Integer) request.getAttribute("totalOrders");
    Integer totalParts = (Integer) request.getAttribute("totalParts");
    
    if (totalVehicles == null) totalVehicles = 0;
    if (totalRepairs == null) totalRepairs = 0;
    if (totalOrders == null) totalOrders = 0;
    if (totalParts == null) totalParts = 0;
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>我的仪表盘 - 汽车维修管理系统</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/@fortawesome/fontawesome-free@5.15.4/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <%@ include file="../header.jsp" %>
    
    <div class="container page-container">
        <div class="page-header text-center">
            <h2 class="page-title justify-content-center"><i class="fas fa-tachometer-alt"></i> 维修人员仪表盘</h2>
            <p class="page-subtitle">欢迎回来，<%= user.getUsername() %>！查看您的工作数据</p>
        </div>
        
        <!-- 统计卡片 -->
        <div class="row mb-4">
            <div class="col-md-3 mb-3">
                <div class="stat-card primary">
                    <div class="stat-icon"><i class="fas fa-car"></i></div>
                    <div class="stat-number"><%= totalVehicles %></div>
                    <div class="stat-label">负责车辆</div>
                </div>
            </div>
            <div class="col-md-3 mb-3">
                <div class="stat-card success">
                    <div class="stat-icon"><i class="fas fa-wrench"></i></div>
                    <div class="stat-number"><%= totalRepairs %></div>
                    <div class="stat-label">维修记录</div>
                </div>
            </div>
            <div class="col-md-3 mb-3">
                <div class="stat-card info">
                    <div class="stat-icon"><i class="fas fa-clipboard-list"></i></div>
                    <div class="stat-number"><%= totalOrders %></div>
                    <div class="stat-label">维修订单</div>
                </div>
            </div>
            <div class="col-md-3 mb-3">
                <div class="stat-card warning">
                    <div class="stat-icon"><i class="fas fa-cogs"></i></div>
                    <div class="stat-number"><%= totalParts %></div>
                    <div class="stat-label">零件使用</div>
                </div>
            </div>
        </div>
        
        <!-- 快捷操作 -->
        <div class="card card-custom mb-4">
            <div class="card-header">
                <i class="fas fa-bolt"></i> 快捷操作
            </div>
            <div class="card-body">
                <div class="row">
                    <div class="col-md-3 mb-2">
                        <a href="${pageContext.request.contextPath}/vehicle/list" class="btn btn-custom btn-primary-custom btn-block">
                            <i class="fas fa-car"></i> 查看车辆
                        </a>
                    </div>
                    <div class="col-md-3 mb-2">
                        <a href="${pageContext.request.contextPath}/repair/list" class="btn btn-custom btn-success-custom btn-block">
                            <i class="fas fa-wrench"></i> 查看维修
                        </a>
                    </div>
                    <div class="col-md-3 mb-2">
                        <a href="${pageContext.request.contextPath}/repairOrder/list" class="btn btn-custom btn-info-custom btn-block">
                            <i class="fas fa-clipboard-list"></i> 查看订单
                        </a>
                    </div>
                    <div class="col-md-3 mb-2">
                        <a href="${pageContext.request.contextPath}/parts/list" class="btn btn-custom btn-warning-custom btn-block">
                            <i class="fas fa-cogs"></i> 查看零件
                        </a>
                    </div>
                </div>
            </div>
        </div>
        
        <!-- 工作提示 -->
        <div class="card card-custom">
            <div class="card-header">
                <i class="fas fa-tasks"></i> 工作提示
            </div>
            <div class="card-body">
                <div class="row">
                    <div class="col-md-4">
                        <div class="alert alert-info" role="alert">
                            <i class="fas fa-info-circle"></i> <strong>待处理任务</strong>
                            <p class="mb-0 mt-2">查看最近的维修任务</p>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="alert alert-warning" role="alert">
                            <i class="fas fa-clock"></i> <strong>即将到期</strong>
                            <p class="mb-0 mt-2">查看即将到期的订单</p>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="alert alert-success" role="alert">
                            <i class="fas fa-check-circle"></i> <strong>已完成</strong>
                            <p class="mb-0 mt-2">更新维修状态</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <%@ include file="../footer.jsp" %>
</body>
</html>