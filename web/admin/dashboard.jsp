<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.carrepair.entity.User" %>
<%@ page import="java.util.Map" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
    
    // 获取统计数据
    Integer totalCustomers = (Integer) request.getAttribute("totalCustomers");
    Integer totalVehicles = (Integer) request.getAttribute("totalVehicles");
    Integer totalMechanics = (Integer) request.getAttribute("totalMechanics");
    Integer totalRepairs = (Integer) request.getAttribute("totalRepairs");
    Integer totalOrders = (Integer) request.getAttribute("totalOrders");
    Integer totalParts = (Integer) request.getAttribute("totalParts");
    Integer totalFeedbacks = (Integer) request.getAttribute("totalFeedbacks");
    Double avgSatisfaction = (Double) request.getAttribute("avgSatisfaction");
    
    if (totalCustomers == null) totalCustomers = 0;
    if (totalVehicles == null) totalVehicles = 0;
    if (totalMechanics == null) totalMechanics = 0;
    if (totalRepairs == null) totalRepairs = 0;
    if (totalOrders == null) totalOrders = 0;
    if (totalParts == null) totalParts = 0;
    if (totalFeedbacks == null) totalFeedbacks = 0;
    if (avgSatisfaction == null) avgSatisfaction = 0.0;
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>系统仪表板 - 汽车维修管理系统</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <%@ include file="../header.jsp" %>
    
    <div class="container page-container">
        <div class="page-header">
            <h2 class="page-title">
                <i class="fas fa-tachometer-alt"></i> 系统仪表板
            </h2>
            <p class="page-subtitle">实时查看系统运行数据和统计信息</p>
        </div>
        
        <!-- 统计卡片第一行 -->
        <div class="row mb-4">
            <div class="col-lg-3 col-md-6 mb-4">
                <div class="stat-card primary animate-fade-in">
                    <div class="stat-icon"><i class="fas fa-users"></i></div>
                    <div class="stat-number"><%= totalCustomers %></div>
                    <div class="stat-label">客户总数</div>
                </div>
            </div>
            <div class="col-lg-3 col-md-6 mb-4">
                <div class="stat-card success animate-fade-in" style="animation-delay: 0.1s">
                    <div class="stat-icon"><i class="fas fa-car"></i></div>
                    <div class="stat-number"><%= totalVehicles %></div>
                    <div class="stat-label">车辆总数</div>
                </div>
            </div>
            <div class="col-lg-3 col-md-6 mb-4">
                <div class="stat-card info animate-fade-in" style="animation-delay: 0.2s">
                    <div class="stat-icon"><i class="fas fa-user-cog"></i></div>
                    <div class="stat-number"><%= totalMechanics %></div>
                    <div class="stat-label">维修人员</div>
                </div>
            </div>
            <div class="col-lg-3 col-md-6 mb-4">
                <div class="stat-card warning animate-fade-in" style="animation-delay: 0.3s">
                    <div class="stat-icon"><i class="fas fa-tools"></i></div>
                    <div class="stat-number"><%= totalRepairs %></div>
                    <div class="stat-label">维修记录</div>
                </div>
            </div>
        </div>
        
        <!-- 统计卡片第二行 -->
        <div class="row mb-4">
            <div class="col-lg-3 col-md-6 mb-4">
                <div class="stat-card danger animate-fade-in" style="animation-delay: 0.4s">
                    <div class="stat-icon"><i class="fas fa-clipboard-list"></i></div>
                    <div class="stat-number"><%= totalOrders %></div>
                    <div class="stat-label">维修订单</div>
                </div>
            </div>
            <div class="col-lg-3 col-md-6 mb-4">
                <div class="stat-card secondary animate-fade-in" style="animation-delay: 0.5s">
                    <div class="stat-icon"><i class="fas fa-cogs"></i></div>
                    <div class="stat-number"><%= totalParts %></div>
                    <div class="stat-label">零件种类</div>
                </div>
            </div>
            <div class="col-lg-3 col-md-6 mb-4">
                <div class="stat-card info animate-fade-in" style="animation-delay: 0.6s">
                    <div class="stat-icon"><i class="fas fa-comments"></i></div>
                    <div class="stat-number"><%= totalFeedbacks %></div>
                    <div class="stat-label">客户反馈</div>
                </div>
            </div>
            <div class="col-lg-3 col-md-6 mb-4">
                <div class="stat-card success animate-fade-in" style="animation-delay: 0.7s">
                    <div class="stat-icon"><i class="fas fa-star"></i></div>
                    <div class="stat-number">
                        <span class="rating-stars">
                            <% for (int i = 1; i <= 5; i++) { %>
                                <% if (i <= avgSatisfaction.intValue()) { %>
                                    <span class="star filled">&#9733;</span>
                                <% } else { %>
                                    <span class="star">&#9734;</span>
                                <% } %>
                            <% } %>
                        </span>
                    </div>
                    <div class="stat-label">平均满意度 (<%= String.format("%.1f", avgSatisfaction) %>/5)</div>
                </div>
            </div>
        </div>
        
        <!-- 快捷操作 -->
        <div class="card-custom mb-4 animate-fade-in" style="animation-delay: 0.8s">
            <div class="card-header">
                <i class="fas fa-bolt"></i> 快捷操作
            </div>
            <div class="card-body">
                <div class="row">
                    <% if ("admin".equals(user.getRole())) { %>
                    <div class="col-lg-2 col-md-4 col-6 mb-3">
                        <a href="${pageContext.request.contextPath}/customer/add" class="btn btn-custom btn-primary-custom btn-block">
                            <i class="fas fa-user-plus"></i> 添加客户
                        </a>
                    </div>
                    <div class="col-lg-2 col-md-4 col-6 mb-3">
                        <a href="${pageContext.request.contextPath}/vehicle/add" class="btn btn-custom btn-success-custom btn-block">
                            <i class="fas fa-car"></i> 添加车辆
                        </a>
                    </div>
                    <div class="col-lg-2 col-md-4 col-6 mb-3">
                        <a href="${pageContext.request.contextPath}/mechanic/add" class="btn btn-custom btn-info-custom btn-block">
                            <i class="fas fa-user-cog"></i> 添加维修员
                        </a>
                    </div>
                    <div class="col-lg-2 col-md-4 col-6 mb-3">
                        <a href="${pageContext.request.contextPath}/repair/add" class="btn btn-custom btn-warning-custom btn-block">
                            <i class="fas fa-wrench"></i> 添加维修
                        </a>
                    </div>
                    <div class="col-lg-2 col-md-4 col-6 mb-3">
                        <a href="${pageContext.request.contextPath}/repairOrder/add" class="btn btn-custom btn-danger-custom btn-block">
                            <i class="fas fa-file-alt"></i> 添加订单
                        </a>
                    </div>
                    <div class="col-lg-2 col-md-4 col-6 mb-3">
                        <a href="${pageContext.request.contextPath}/parts/add" class="btn btn-custom btn-primary-custom btn-block" style="background: linear-gradient(135deg, #1a237e 0%, #0d47a1 100%);">
                            <i class="fas fa-plus-circle"></i> 添加零件
                        </a>
                    </div>
                    <% } else if ("mechanic".equals(user.getRole())) { %>
                    <div class="col-md-3 mb-3">
                        <a href="${pageContext.request.contextPath}/vehicle/list" class="btn btn-custom btn-success-custom btn-block">
                            <i class="fas fa-car"></i> 查看车辆
                        </a>
                    </div>
                    <div class="col-md-3 mb-3">
                        <a href="${pageContext.request.contextPath}/repair/list" class="btn btn-custom btn-warning-custom btn-block">
                            <i class="fas fa-tools"></i> 查看维修
                        </a>
                    </div>
                    <div class="col-md-3 mb-3">
                        <a href="${pageContext.request.contextPath}/repairOrder/list" class="btn btn-custom btn-danger-custom btn-block">
                            <i class="fas fa-clipboard-list"></i> 查看订单
                        </a>
                    </div>
                    <div class="col-md-3 mb-3">
                        <a href="${pageContext.request.contextPath}/parts/list" class="btn btn-custom btn-info-custom btn-block">
                            <i class="fas fa-cogs"></i> 查看零件
                        </a>
                    </div>
                    <% } else if ("customer".equals(user.getRole())) { %>
                    <div class="col-md-3 mb-3">
                        <a href="${pageContext.request.contextPath}/customer/viewOwn" class="btn btn-custom btn-primary-custom btn-block">
                            <i class="fas fa-user"></i> 个人信息
                        </a>
                    </div>
                    <div class="col-md-3 mb-3">
                        <a href="${pageContext.request.contextPath}/vehicle/list" class="btn btn-custom btn-success-custom btn-block">
                            <i class="fas fa-car"></i> 我的车辆
                        </a>
                    </div>
                    <div class="col-md-3 mb-3">
                        <a href="${pageContext.request.contextPath}/feedback/my" class="btn btn-custom btn-info-custom btn-block">
                            <i class="fas fa-comments"></i> 我的反馈
                        </a>
                    </div>
                    <div class="col-md-3 mb-3">
                        <a href="${pageContext.request.contextPath}/feedback/add" class="btn btn-custom btn-warning-custom btn-block">
                            <i class="fas fa-plus"></i> 添加反馈
                        </a>
                    </div>
                    <% } %>
                </div>
            </div>
        </div>
    </div>
    
    <%@ include file="../footer.jsp" %>
    
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>