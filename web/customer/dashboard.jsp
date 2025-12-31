<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.carrepair.entity.User" %>
<%@ page import="java.util.Map" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || !"customer".equals(user.getRole())) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
    
    // 获取客户相关统计数据
    Integer totalVehicles = (Integer) request.getAttribute("totalVehicles");
    Integer totalRepairs = (Integer) request.getAttribute("totalRepairs");
    Integer totalFeedbacks = (Integer) request.getAttribute("totalFeedbacks");
    Double avgSatisfaction = (Double) request.getAttribute("avgSatisfaction");
    
    if (totalVehicles == null) totalVehicles = 0;
    if (totalRepairs == null) totalRepairs = 0;
    if (totalFeedbacks == null) totalFeedbacks = 0;
    if (avgSatisfaction == null) avgSatisfaction = 0.0;
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>我的仪表板 - 汽车维修管理系统</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/@fortawesome/fontawesome-free@5.15.4/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <%@ include file="../header.jsp" %>
    
    <div class="container page-container">
        <div class="page-header text-center">
            <div class="user-avatar mb-3">
                <i class="fas fa-user-circle"></i>
            </div>
            <h2 class="page-title">欢迎回来，<%= user.getUsername() %>！</h2>
            <p class="page-subtitle">这是您的个人服务中心</p>
        </div>
        
        <!-- 统计卡片 -->
        <div class="row mb-5">
            <div class="col-md-3 mb-4">
                <div class="stat-card primary">
                    <div class="stat-icon"><i class="fas fa-car"></i></div>
                    <div class="stat-number"><%= totalVehicles %></div>
                    <div class="stat-label">我的车辆</div>
                </div>
            </div>
            <div class="col-md-3 mb-4">
                <div class="stat-card success">
                    <div class="stat-icon"><i class="fas fa-wrench"></i></div>
                    <div class="stat-number"><%= totalRepairs %></div>
                    <div class="stat-label">维修记录</div>
                </div>
            </div>
            <div class="col-md-3 mb-4">
                <div class="stat-card info">
                    <div class="stat-icon"><i class="fas fa-comments"></i></div>
                    <div class="stat-number"><%= totalFeedbacks %></div>
                    <div class="stat-label">我的反馈</div>
                </div>
            </div>
            <div class="col-md-3 mb-4">
                <div class="stat-card warning">
                    <div class="stat-icon"><i class="fas fa-star"></i></div>
                    <div class="stat-number"><%= String.format("%.1f", avgSatisfaction) %></div>
                    <div class="stat-label">平均满意度</div>
                    <div class="rating-stars mt-2">
                        <% for (int i = 1; i <= 5; i++) { %>
                            <span class="star <%= i <= avgSatisfaction.intValue() ? "filled" : "" %>">&#9733;</span>
                        <% } %>
                    </div>
                </div>
            </div>
        </div>
                
        <!-- 快捷操作 -->
        <div class="card card-custom mb-5 animate-fade-in">
            <div class="card-header">
                <i class="fas fa-bolt"></i> 快捷操作
            </div>
            <div class="card-body">
                <div class="row">
                    <div class="col-md-3 mb-3">
                        <a href="${pageContext.request.contextPath}/customer/viewOwn" class="btn btn-custom btn-primary-custom btn-block">
                            <i class="fas fa-user"></i> 个人信息
                        </a>
                    </div>
                    <div class="col-md-3 mb-3">
                        <a href="${pageContext.request.contextPath}/vehicle/list" class="btn btn-custom btn-success btn-block">
                            <i class="fas fa-car"></i> 我的车辆
                        </a>
                    </div>
                    <div class="col-md-3 mb-3">
                        <a href="${pageContext.request.contextPath}/feedback/my" class="btn btn-custom btn-info btn-block">
                            <i class="fas fa-comments"></i> 我的反馈
                        </a>
                    </div>
                    <div class="col-md-3 mb-3">
                        <a href="${pageContext.request.contextPath}/feedback/add" class="btn btn-custom btn-warning btn-block">
                            <i class="fas fa-plus-circle"></i> 添加反馈
                        </a>
                    </div>
                </div>
            </div>
        </div>
        
        <!-- 最近活动 -->
        <div class="card card-custom animate-fade-in">
            <div class="card-header">
                <i class="fas fa-history"></i> 服务提示
            </div>
            <div class="card-body">
                <div class="row">
                    <div class="col-md-6">
                        <div class="d-flex align-items-center mb-3">
                            <div class="feature-icon mr-3">
                                <i class="fas fa-clipboard-list"></i>
                            </div>
                            <div>
                                <h6 class="mb-0">查看维修记录</h6>
                                <small class="text-muted">了解您车辆的维修历史</small>
                            </div>
                        </div>
                        <div class="d-flex align-items-center mb-3">
                            <div class="feature-icon mr-3">
                                <i class="fas fa-car-side"></i>
                            </div>
                            <div>
                                <h6 class="mb-0">查看车辆状态</h6>
                                <small class="text-muted">管理您的爱车信息</small>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="d-flex align-items-center mb-3">
                            <div class="feature-icon mr-3">
                                <i class="fas fa-comment-dots"></i>
                            </div>
                            <div>
                                <h6 class="mb-0">提交服务反馈</h6>
                                <small class="text-muted">帮助我们改进服务质量</small>
                            </div>
                        </div>
                        <div class="d-flex align-items-center mb-3">
                            <div class="feature-icon mr-3">
                                <i class="fas fa-calendar-check"></i>
                            </div>
                            <div>
                                <h6 class="mb-0">预约维修服务</h6>
                                <small class="text-muted">联系客服安排维修</small>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <%@ include file="../footer.jsp" %>
</body>
</html>