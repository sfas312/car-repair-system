<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.carrepair.entity.User" %>
<%@ page import="com.carrepair.entity.Customer" %>
<%@ page import="java.util.List" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || (!"admin".equals(user.getRole()) && !"mechanic".equals(user.getRole()))) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
    
    List<Customer> customers = (List<Customer>) request.getAttribute("customers");
    if (customers == null) customers = new java.util.ArrayList<>();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>添加车辆 - 汽车维修管理系统</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
</head>
<body>
    <%@ include file="../header.jsp" %>
    
    <div class="container mt-5">
        <div class="row">
            <div class="col-md-8 offset-md-2">
                <h2>添加车辆</h2>
                
                <form action="${pageContext.request.contextPath}/vehicle/add" method="post">
                    <div class="form-group">
                        <label for="model">车辆型号</label>
                        <input type="text" class="form-control" id="model" name="model" required>
                    </div>
                    <div class="form-group">
                        <label for="licensePlate">车牌号</label>
                        <input type="text" class="form-control" id="licensePlate" name="licensePlate" required>
                    </div>
                    <div class="form-group">
                        <label for="color">颜色</label>
                        <input type="text" class="form-control" id="color" name="color">
                    </div>
                    <div class="form-group">
                        <label for="customerId">所属客户</label>
                        <select class="form-control" id="customerId" name="customerId" required>
                            <% for (Customer customer : customers) { %>
                            <option value="<%= customer.getId() %>"><%= customer.getName() %> (<%= customer.getIdCard() %>)</option>
                            <% } %>
                        </select>
                    </div>
                    
                    <button type="submit" class="btn btn-primary">添加</button>
                    <a href="${pageContext.request.contextPath}/vehicle/list" class="btn btn-secondary">取消</a>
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