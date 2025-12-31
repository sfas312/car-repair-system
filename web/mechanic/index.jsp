<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.carrepair.entity.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || !"mechanic".equals(user.getRole())) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>维修人员首页 - 汽车维修管理系统</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/@fortawesome/fontawesome-free@5.15.4/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <%@ include file="../header.jsp" %>
    
    <div class="container page-container">
        <div class="text-center mb-5">
            <div class="mb-4">
                <div class="avatar-large mx-auto">
                    <i class="fas fa-user-cog"></i>
                </div>
            </div>
            <h2 class="page-title justify-content-center"><i class="fas fa-tools"></i> 欢迎回来，<%= user.getUsername() %>！</h2>
            <p class="page-subtitle">您可以通过下方卡片快速访问各项功能</p>
        </div>
        
        <div class="row">
            <div class="col-md-4 mb-4">
                <div class="feature-card">
                    <div class="icon-wrapper" style="background: linear-gradient(135deg, #2e7d32 0%, #1b5e20 100%);">
                        <i class="fas fa-car"></i>
                    </div>
                    <h5>车辆管理</h5>
                    <p>管理车辆信息</p>
                    <a href="${pageContext.request.contextPath}/vehicle/list" class="btn btn-custom btn-success-custom">
                        <i class="fas fa-arrow-right"></i> 进入管理
                    </a>
                </div>
            </div>
            <div class="col-md-4 mb-4">
                <div class="feature-card">
                    <div class="icon-wrapper">
                        <i class="fas fa-wrench"></i>
                    </div>
                    <h5>维修信息管理</h5>
                    <p>管理维修记录</p>
                    <a href="${pageContext.request.contextPath}/repair/list" class="btn btn-custom btn-primary-custom">
                        <i class="fas fa-arrow-right"></i> 进入管理
                    </a>
                </div>
            </div>
            <div class="col-md-4 mb-4">
                <div class="feature-card">
                    <div class="icon-wrapper" style="background: linear-gradient(135deg, #0288d1 0%, #01579b 100%);">
                        <i class="fas fa-clipboard-list"></i>
                    </div>
                    <h5>维修订单管理</h5>
                    <p>管理维修订单</p>
                    <a href="${pageContext.request.contextPath}/repairOrder/list" class="btn btn-custom btn-info-custom">
                        <i class="fas fa-arrow-right"></i> 进入管理
                    </a>
                </div>
            </div>
        </div>
        
        <div class="row">
            <div class="col-md-4 mb-4">
                <div class="feature-card">
                    <div class="icon-wrapper" style="background: linear-gradient(135deg, #f57c00 0%, #e65100 100%);">
                        <i class="fas fa-cogs"></i>
                    </div>
                    <h5>零件库存管理</h5>
                    <p>管理零件库存</p>
                    <a href="${pageContext.request.contextPath}/parts/list" class="btn btn-custom btn-warning-custom">
                        <i class="fas fa-arrow-right"></i> 进入管理
                    </a>
                </div>
            </div>
            <div class="col-md-4 mb-4">
                <div class="feature-card">
                    <div class="icon-wrapper" style="background: linear-gradient(135deg, #1a237e 0%, #0d47a1 100%);">
                        <i class="fas fa-tachometer-alt"></i>
                    </div>
                    <h5>我的仪表盘</h5>
                    <p>查看我的统计信息</p>
                    <a href="${pageContext.request.contextPath}/mechanic/dashboard" class="btn btn-custom" style="background: linear-gradient(135deg, #1a237e 0%, #0d47a1 100%); color: #fff;">
                        <i class="fas fa-arrow-right"></i> 进入仪表盘
                    </a>
                </div>
            </div>
        </div>
    </div>
    
    <style>
        .avatar-large {
            width: 100px;
            height: 100px;
            background: linear-gradient(135deg, #2e7d32 0%, #1b5e20 100%);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 3rem;
            color: #fff;
            box-shadow: 0 4px 20px rgba(46, 125, 50, 0.3);
        }
    </style>
    
    <%@ include file="../footer.jsp" %>
</body>
</html>