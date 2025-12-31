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
                <h2 class="text-center">我的仪表板</h2>
                <p class="text-center">欢迎，<%= user.getUsername() %>！</p>
                
                <div class="row mt-4">
                    <div class="col-md-3">
                        <div class="card stat-card bg-primary text-white">
                            <div class="card-body text-center">
                                <div class="stat-icon">🚗</div>
                                <div class="stat-number"><%= totalVehicles %></div>
                                <div class="stat-label">我的车辆</div>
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
                                <div class="stat-icon">💬</div>
                                <div class="stat-number"><%= totalFeedbacks %></div>
                                <div class="stat-label">我的反馈</div>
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
                                <div class="stat-label">我的满意度<br>(<%= String.format("%.2f", avgSatisfaction) %>/5.00)</div>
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
                        </div>
                    </div>
                </div>
                
                <!-- 最近活动 -->
                <div class="row mt-5">
                    <div class="col-md-12">
                        <h3>最近活动</h3>
                        <div class="card">
                            <div class="card-body">
                                <p>这里可以显示客户最近的活动，例如最近的维修记录、反馈等。</p>
                                <ul>
                                    <li>查看最近的维修记录</li>
                                    <li>查看我的车辆状态</li>
                                    <li>提交服务反馈</li>
                                    <li>预约维修服务</li>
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