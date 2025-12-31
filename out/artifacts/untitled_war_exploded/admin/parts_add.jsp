<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.carrepair.entity.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || (!"admin".equals(user.getRole()) && !"mechanic".equals(user.getRole()))) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>添加零件 - 汽车维修管理系统</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
</head>
<body>
    <%@ include file="../header.jsp" %>
    
    <div class="container mt-5">
        <div class="row">
            <div class="col-md-8 offset-md-2">
                <h2>添加零件</h2>
                
                <form action="${pageContext.request.contextPath}/parts/add" method="post">
                    <div class="form-group">
                        <label for="partNumber">零件编号</label>
                        <input type="text" class="form-control" id="partNumber" name="partNumber" required>
                    </div>
                    <div class="form-group">
                        <label for="partName">零件名称</label>
                        <input type="text" class="form-control" id="partName" name="partName" required>
                    </div>
                    <div class="form-group">
                        <label for="remainingQuantity">剩余数量</label>
                        <input type="number" class="form-control" id="remainingQuantity" name="remainingQuantity" min="0" required>
                    </div>
                    <div class="form-group">
                        <label for="category">分类</label>
                        <input type="text" class="form-control" id="category" name="category">
                    </div>
                    <div class="form-group">
                        <label for="description">简介</label>
                        <textarea class="form-control" id="description" name="description" rows="3"></textarea>
                    </div>
                    
                    <button type="submit" class="btn btn-primary">添加</button>
                    <a href="${pageContext.request.contextPath}/parts/list" class="btn btn-secondary">取消</a>
                </form>
                
                <% if (request.getAttribute("error") != null) { %>
                <div class="alert alert-danger mt-3" role="alert">
                    <%= request.getAttribute("error") %>
                </div>
                <% } %>
            </div>
        </div>
    </div>
    
    <%@ include file="../footer.jsp" %>
</body>
</html>