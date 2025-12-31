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
    <title>系统仪表板 - 汽车维修管理系统</title>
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
        .satisfaction-stars {
            font-size: 1.5em;
            text-align: center;
        }
        .satisfaction-stars .filled {
            color: #ffc107;
        }
        .satisfaction-stars .empty {
            color: #ddd;
        }
    </style>
</head>
<body>
    <%@ include file="../header.jsp" %>
    
    <div class="container mt-5">
        <div class="row">
            <div class="col-md-12">
                <h2 class="text-center">系统仪表板</h2>
                <p class="text-center">欢迎，<%= user.getUsername() %>！</p>
                
                <div class="row mt-4">
                    <div class="col-md-3">
                        <div class="card stat-card bg-primary text-white">
                            <div class="card-body text-center">
                                <div class="stat-icon">👥</div>
                                <div class="stat-number"><%= totalCustomers %></div>
                                <div class="stat-label">客户总数</div>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="card stat-card bg-success text-white">
                            <div class="card-body text-center">
                                <div class="stat-icon">🚗</div>
                                <div class="stat-number"><%= totalVehicles %></div>
                                <div class="stat-label">车辆总数</div>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="card stat-card bg-info text-white">
                            <div class="card-body text-center">
                                <div class="stat-icon">🔧</div>
                                <div class="stat-number"><%= totalMechanics %></div>
                                <div class="stat-label">维修人员</div>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="card stat-card bg-warning text-white">
                            <div class="card-body text-center">
                                <div class="stat-icon">📝</div>
                                <div class="stat-number"><%= totalRepairs %></div>
                                <div class="stat-label">维修记录</div>
                            </div>
                        </div>
                    </div>
                </div>
                
                <div class="row mt-4">
                    <div class="col-md-3">
                        <div class="card stat-card bg-danger text-white">
                            <div class="card-body text-center">
                                <div class="stat-icon">📋</div>
                                <div class="stat-number"><%= totalOrders %></div>
                                <div class="stat-label">维修订单</div>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="card stat-card bg-secondary text-white">
                            <div class="card-body text-center">
                                <div class="stat-icon">⚙️</div>
                                <div class="stat-number"><%= totalParts %></div>
                                <div class="stat-label">零件种类</div>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="card stat-card bg-light text-dark">
                            <div class="card-body text-center">
                                <div class="stat-icon">💬</div>
                                <div class="stat-number"><%= totalFeedbacks %></div>
                                <div class="stat-label">客户反馈</div>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="card stat-card bg-light text-dark">
                            <div class="card-body text-center">
                                <div class="stat-icon">⭐</div>
                                <div class="stat-number satisfaction-stars">
                                    <% for (int i = 1; i <= 5; i++) { %>
                                        <% if (i <= avgSatisfaction.intValue()) { %>
                                            <span class="filled">&#9733;</span>
                                        <% } else { %>
                                            <span class="empty">&#9734;</span>
                                        <% } %>
                                    <% } %>
                                </div>
                                <div class="stat-label">平均满意度<br>(<%= String.format("%.2f", avgSatisfaction) %>/5.00)</div>
                            </div>
                        </div>
                    </div>
                </div>
                
                <!-- 快捷操作 -->
                <div class="row mt-5">
                    <div class="col-md-12">
                        <h3>快捷操作</h3>
                        <div class="row">
                            <% if ("admin".equals(user.getRole())) { %>
                            <div class="col-md-2">
                                <a href="${pageContext.request.contextPath}/customer/add" class="btn btn-primary btn-block">添加客户</a>
                            </div>
                            <div class="col-md-2">
                                <a href="${pageContext.request.contextPath}/vehicle/add" class="btn btn-primary btn-block">添加车辆</a>
                            </div>
                            <div class="col-md-2">
                                <a href="${pageContext.request.contextPath}/mechanic/add" class="btn btn-primary btn-block">添加维修人员</a>
                            </div>
                            <div class="col-md-2">
                                <a href="${pageContext.request.contextPath}/repair/add" class="btn btn-primary btn-block">添加维修</a>
                            </div>
                            <div class="col-md-2">
                                <a href="${pageContext.request.contextPath}/repairOrder/add" class="btn btn-primary btn-block">添加订单</a>
                            </div>
                            <div class="col-md-2">
                                <a href="${pageContext.request.contextPath}/parts/add" class="btn btn-primary btn-block">添加零件</a>
                            </div>
                            <% } else if ("mechanic".equals(user.getRole())) { %>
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
                            <% } else if ("customer".equals(user.getRole())) { %>
                            <div class="col-md-3">
                                <a href="${pageContext.request.contextPath}/customer/viewOwn" class="btn btn-primary btn-block">个人信息</a>
                            </div>
                            <div class="col-md-3">
                                <a href="${pageContext.request.contextPath}/vehicle/list" class="btn btn-primary btn-block">我的车辆</a>
                            </div>
                            <div class="col-md-3">
                                <a href="${pageContext.request.contextPath}/feedback/my" class="btn btn-primary btn-block">我的反馈</a>
                            </div>
                            <div class="col-md-3">
                                <a href="${pageContext.request.contextPath}/feedback/add" class="btn btn-primary btn-block">添加反馈</a>
                            </div>
                            <% } %>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <%@ include file="../footer.jsp" %>
</body>
</html>