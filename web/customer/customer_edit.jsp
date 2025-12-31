<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.carrepair.entity.User" %>
<%@ page import="com.carrepair.entity.Customer" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || !"customer".equals(user.getRole())) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
    
    Customer customer = (Customer) request.getAttribute("customer");
    if (customer == null) {
        response.sendRedirect(request.getContextPath() + "/customer/viewOwn");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>编辑我的信息 - 汽车维修管理系统</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
</head>
<body>
    <%@ include file="../header.jsp" %>
    
    <div class="container mt-5">
        <div class="row">
            <div class="col-md-8 offset-md-2">
                <h2>编辑我的信息</h2>
                
                <form action="${pageContext.request.contextPath}/customer/updateOwn" method="post">
                    <input type="hidden" name="id" value="<%= customer.getId() %>">
                    <div class="form-group">
                        <label for="name">姓名</label>
                        <input type="text" class="form-control" id="name" name="name" value="<%= customer.getName() %>" required readonly>
                    </div>
                    <div class="form-group">
                        <label for="gender">性别</label>
                        <select class="form-control" id="gender" name="gender" required readonly>
                            <option value="男" <%= "男".equals(customer.getGender()) ? "selected" : "" %>>男</option>
                            <option value="女" <%= "女".equals(customer.getGender()) ? "selected" : "" %>>女</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label for="idCard">身份证号</label>
                        <input type="text" class="form-control" id="idCard" name="idCard" value="<%= customer.getIdCard() %>" required readonly>
                    </div>
                    <div class="form-group">
                        <label for="phone">联系方式</label>
                        <input type="text" class="form-control" id="phone" name="phone" value="<%= customer.getPhone() %>" required>
                    </div>
                    <div class="form-group">
                        <label for="email">邮箱</label>
                        <input type="email" class="form-control" id="email" name="email" value="<%= customer.getEmail() %>" required>
                    </div>
                    
                    <button type="submit" class="btn btn-primary">更新</button>
                    <a href="${pageContext.request.contextPath}/customer/viewOwn" class="btn btn-secondary">取消</a>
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