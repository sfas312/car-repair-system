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
</head>
<body>
    <%@ include file="../header.jsp" %>
    
    <div class="container mt-5">
        <div class="row">
            <div class="col-md-12">
                <h2 class="text-center">维修人员首页</h2>
                <p class="text-center">欢迎，<%= user.getUsername() %>！</p>
                
                <div class="row mt-4">
                    <div class="col-md-4">
                        <div class="card">
                            <div class="card-body text-center">
                                <h5 class="card-title">车辆管理</h5>
                                <p class="card-text">管理车辆信息</p>
                                <a href="${pageContext.request.contextPath}/vehicle/list" class="btn btn-primary">进入管理</a>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="card">
                            <div class="card-body text-center">
                                <h5 class="card-title">维修信息管理</h5>
                                <p class="card-text">管理维修记录</p>
                                <a href="${pageContext.request.contextPath}/repair/list" class="btn btn-primary">进入管理</a>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="card">
                            <div class="card-body text-center">
                                <h5 class="card-title">维修订单管理</h5>
                                <p class="card-text">管理维修订单</p>
                                <a href="${pageContext.request.contextPath}/repairOrder/list" class="btn btn-primary">进入管理</a>
                            </div>
                        </div>
                    </div>
                </div>
                
                <div class="row mt-4">
                    <div class="col-md-4">
                        <div class="card">
                            <div class="card-body text-center">
                                <h5 class="card-title">零件库存管理</h5>
                                <p class="card-text">管理零件库存</p>
                                <a href="${pageContext.request.contextPath}/parts/list" class="btn btn-primary">进入管理</a>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-4 offset-md-0">
                        <div class="card">
                            <div class="card-body text-center">
                                <h5 class="card-title">我的仪表板</h5>
                                <p class="card-text">查看我的统计信息</p>
                                <a href="${pageContext.request.contextPath}/mechanic/dashboard" class="btn btn-primary">进入仪表板</a>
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