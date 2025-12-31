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
    <title>我的仪表板 - 汽车维修管理系统</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
    <style>
        .stat-card {
            border-radius: 10px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
            transition: transform 0.3s;
            height: 100%;
        }
        .stat-card:hover {
            transform: translateY(-5px);
        }
        .stat-icon {
            font-size: 2.5em;
            text-align: center;
            margin-bottom: 15px;
        }
        .stat-number {
            font-size: 2em;
            font-weight: bold;
            text-align: center;
        }
        .stat-label {
            text-align: center;
            color: #6c757d;
        }
    </style>
</head>
<body>
    <%@ include file="../header.jsp" %>
    
    <div class="container mt-5">
        <div class="row">
            <div class="col-md-12">
                <h2 class="text-center">我的仪表板</h2>
                <p class="text-center">欢迎，<%= user.getUsername() %>！</p>
                
                <div class="row mt-4">
                    <div class="col-md-3">
                        <div class="card stat-card bg-primary text-white">
                            <div class="card-body text-center">
                                <div class="stat-icon">🚗</div>
                                <div class="stat-number"><%= totalVehicles %></div>
                                <div class="stat-label">负责车辆</div>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="card stat-card bg-success text-white">
                            <div class="card-body text-center">
                                <div class="stat-icon">🔧</div>
                                <div class="stat-number"><%= totalRepairs %></div>
                                <div class="stat-label">维修记录</div>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="card stat-card bg-info text-white">
                            <div class="card-body text-center">
                                <div class="stat-icon">📋</div>
                                <div class="stat-number"><%= totalOrders %></div>
                                <div class="stat-label">维修订单</div>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="card stat-card bg-warning text-white">
                            <div class="card-body text-center">
                                <div class="stat-icon">⚙️</div>
                                <div class="stat-number"><%= totalParts %></div>
                                <div class="stat-label">零件使用</div>
                            </div>
                        </div>
                    </div>
                </div>
                
                <!-- 快捷操作 -->
                <div class="row mt-5">
                    <div class="col-md-12">
                        <h3>快捷操作</h3>
                        <div class="row">
                            <div class="col-md-3">
                                <a href="${pageContext.request.contextPath}/vehicle/list" class="btn btn-primary btn-block">查看车辆</a>
                            </div>
                            <div class="col-md-3">
                                <a href="${pageContext.request.contextPath}/repair/list" class="btn btn-primary btn-block">查看维修</a>
                            </div>
                            <div class="col-md-3">
                                <a href="${pageContext.request.contextPath}/repairOrder/list" class="btn btn-primary btn-block">查看订单</a>
                            </div>
                            <div class="col-md-3">
                                <a href="${pageContext.request.contextPath}/parts/list" class="btn btn-primary btn-block">查看零件</a>
                            </div>
                        </div>
                    </div>
                </div>
                
                <!-- 最近活动 -->
                <div class="row mt-5">
                    <div class="col-md-12">
                        <h3>最近活动</h3>
                        <div class="card">
                            <div class="card-body">
                                <p>这里可以显示维修人员的最近活动，例如最近完成的维修任务、即将到期的订单等。</p>
                                <ul>
                                    <li>查看最近的维修任务</li>
                                    <li>查看待处理的订单</li>
                                    <li>更新维修状态</li>
                                </ul>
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