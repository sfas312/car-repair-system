<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.carrepair.entity.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || !"admin".equals(user.getRole())) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>添加维修人员 - 汽车维修管理系统</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
</head>
<body>
    <%@ include file="../header.jsp" %>
    
    <div class="container mt-5">
        <div class="row">
            <div class="col-md-8 offset-md-2">
                <h2>添加维修人员</h2>
                
                <form action="${pageContext.request.contextPath}/mechanic/add" method="post">
                    <div class="form-group">
                        <label for="employeeId">工号</label>
                        <input type="text" class="form-control" id="employeeId" name="employeeId" required>
                    </div>
                    <div class="form-group">
                        <label for="name">姓名</label>
                        <input type="text" class="form-control" id="name" name="name" required>
                    </div>
                    <div class="form-group">
                        <label for="gender">性别</label>
                        <select class="form-control" id="gender" name="gender" required>
                            <option value="男">男</option>
                            <option value="女">女</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label for="idCard">身份证号</label>
                        <input type="text" class="form-control" id="idCard" name="idCard" required>
                    </div>
                    <div class="form-group">
                        <label for="experienceYears">工龄</label>
                        <input type="number" class="form-control" id="experienceYears" name="experienceYears" min="0" required>
                    </div>
                    <div class="form-group">
                        <label for="phone">联系方式</label>
                        <input type="text" class="form-control" id="phone" name="phone">
                    </div>
                    
                    <button type="submit" class="btn btn-primary">添加</button>
                    <a href="${pageContext.request.contextPath}/mechanic/list" class="btn btn-secondary">取消</a>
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