<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.carrepair.entity.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || !"customer".equals(user.getRole())) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>客户首页 - 汽车维修管理系统</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
</head>
<body>
    <%@ include file="../header.jsp" %>
    
    <div class="container page-container">
        <div class="text-center mb-5">
            <div class="mb-4">
                <div class="avatar-large mx-auto">
                    <i class="fas fa-user"></i>
                </div>
            </div>
            <h2 class="page-title justify-content-center"><i class="fas fa-home"></i> 欢迎回来，<%= user.getUsername() %>！</h2>
            <p class="page-subtitle">您可以通过下方卡片快速访问各项功能</p>
        </div>
        
        <div class="row">
            <div class="col-md-4 mb-4">
                <div class="feature-card">
                    <div class="icon-wrapper">
                        <i class="fas fa-user-circle"></i>
                    </div>
                    <h5>个人信息</h5>
                    <p>查看和编辑您的个人信息</p>
                    <a href="${pageContext.request.contextPath}/customer/viewOwn" class="btn btn-custom btn-primary-custom">
                        <i class="fas fa-arrow-right"></i> 进入管理
                    </a>
                </div>
            </div>
            <div class="col-md-4 mb-4">
                <div class="feature-card">
                    <div class="icon-wrapper" style="background: linear-gradient(135deg, #2e7d32 0%, #1b5e20 100%);">
                        <i class="fas fa-car"></i>
                    </div>
                    <h5>我的车辆</h5>
                    <p>查看您的车辆信息</p>
                    <a href="${pageContext.request.contextPath}/vehicle/list" class="btn btn-custom btn-success-custom">
                        <i class="fas fa-arrow-right"></i> 查看车辆
                    </a>
                </div>
            </div>
            <div class="col-md-4 mb-4">
                <div class="feature-card">
                    <div class="icon-wrapper" style="background: linear-gradient(135deg, #0288d1 0%, #01579b 100%);">
                        <i class="fas fa-comments"></i>
                    </div>
                    <h5>我的反馈</h5>
                    <p>查看您的反馈记录</p>
                    <a href="${pageContext.request.contextPath}/feedback/my" class="btn btn-custom btn-info-custom">
                        <i class="fas fa-arrow-right"></i> 查看反馈
                    </a>
                </div>
            </div>
        </div>
        
        <div class="row">
            <div class="col-md-4 mb-4">
                <div class="feature-card">
                    <div class="icon-wrapper" style="background: linear-gradient(135deg, #f57c00 0%, #e65100 100%);">
                        <i class="fas fa-plus-circle"></i>
                    </div>
                    <h5>添加反馈</h5>
                    <p>提交您的服务体验反馈</p>
                    <a href="${pageContext.request.contextPath}/feedback/add" class="btn btn-custom btn-warning-custom">
                        <i class="fas fa-arrow-right"></i> 添加反馈
                    </a>
                </div>
            </div>
            <div class="col-md-4 mb-4">
                <div class="feature-card">
                    <div class="icon-wrapper" style="background: linear-gradient(135deg, #1a237e 0%, #0d47a1 100%);">
                        <i class="fas fa-tachometer-alt"></i>
                    </div>
                    <h5>我的仪表盘</h5>
                    <p>查看您的统计信息</p>
                    <a href="${pageContext.request.contextPath}/customer/dashboard" class="btn btn-custom" style="background: linear-gradient(135deg, #1a237e 0%, #0d47a1 100%); color: #fff;">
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
            background: linear-gradient(135deg, var(--primary-color) 0%, var(--primary-dark) 100%);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 3rem;
            color: #fff;
            box-shadow: 0 4px 20px rgba(198, 40, 40, 0.3);
        }
    </style>
    
    <%@ include file="../footer.jsp" %>
</body>
</html>