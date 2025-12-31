<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>错误页面</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
</head>
<body>
    <div class="container mt-5">
        <div class="row justify-content-center">
            <div class="col-md-6">
                <div class="card">
                    <div class="card-header">
                        <h3 class="text-danger">错误</h3>
                    </div>
                    <div class="card-body text-center">
                        <p class="text-danger">${error}</p>
                        <a href="javascript:history.back()" class="btn btn-primary">返回</a>
                        <a href="${pageContext.request.contextPath}/" class="btn btn-secondary">首页</a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>