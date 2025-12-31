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
    
    <div class="container mt-5">
        <div class="row">
            <div class="col-md-12">
                <h2 class="text-center">客户首页</h2>
                <p class="text-center">欢迎，<%= user.getUsername() %>！</p>
                
                <div class="row mt-4">
                    <div class="col-md-4">
                        <div class="card">
                            <div class="card-body text-center">
                                <h5 class="card-title">个人信息</h5>
                                <p class="card-text">查看和编辑个人信息</p>
                                <a href="${pageContext.request.contextPath}/customer/viewOwn" class="btn btn-primary">进入管理</a>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="card">
                            <div class="card-body text-center">
                                <h5 class="card-title">我的车辆</h5>
                                <p class="card-text">查看我的车辆信息</p>
                                <a href="${pageContext.request.contextPath}/vehicle/list" class="btn btn-primary">进入管理</a>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="card">
                            <div class="card-body text-center">
                                <h5 class="card-title">我的反馈</h5>
                                <p class="card-text">查看我的反馈记录</p>
                                <a href="${pageContext.request.contextPath}/feedback/my" class="btn btn-primary">进入管理</a>
                            </div>
                        </div>
                    </div>
                </div>
                
                <div class="row mt-4">
                    <div class="col-md-4">
                        <div class="card">
                            <div class="card-body text-center">
                                <h5 class="card-title">添加反馈</h5>
                                <p class="card-text">添加新的反馈</p>
                                <a href="${pageContext.request.contextPath}/feedback/add" class="btn btn-primary">进入管理</a>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-4 offset-md-0">
                        <div class="card">
                            <div class="card-body text-center">
                                <h5 class="card-title">我的仪表板</h5>
                                <p class="card-text">查看我的统计信息</p>
                                <a href="${pageContext.request.contextPath}/customer/dashboard" class="btn btn-primary">进入仪表板</a>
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