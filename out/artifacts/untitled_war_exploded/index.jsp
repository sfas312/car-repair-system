<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>汽车维修管理系统</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
        <div class="container">
            <a class="navbar-brand" href="${pageContext.request.contextPath}/">汽车维修管理系统</a>
            <div class="navbar-nav ml-auto">
                <a class="nav-link" href="${pageContext.request.contextPath}/login">登录</a>
            </div>
        </div>
    </nav>

    <div class="container mt-5">
        <div class="row justify-content-center">
            <div class="col-md-8">
                <div class="jumbotron">
                    <h1 class="text-center">欢迎使用汽车维修管理系统</h1>
                    <p class="lead text-center">这是一个功能完善的汽车维修管理系统，支持管理员、维修人员和客户三种角色。</p>
                    <hr class="my-4">
                    <p>系统功能包括：</p>
                    <ul>
                        <li>客户信息管理</li>
                        <li>车辆信息管理</li>
                        <li>维修人员信息管理</li>
                        <li>维修信息管理</li>
                        <li>维修订单管理</li>
                        <li>零件库存管理</li>
                        <li>客户反馈评价</li>
                    </ul>
                    <div class="text-center">
                        <a class="btn btn-primary btn-lg" href="${pageContext.request.contextPath}/login" role="button">立即登录</a>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <footer class="footer bg-light py-3 mt-5">
        <div class="container text-center">
            <span class="text-muted">© 2025 汽车维修管理系统. 版权所有.</span>
        </div>
    </footer>
</body>
</html>