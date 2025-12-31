<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.carrepair.entity.User" %>
<%@ page import="com.carrepair.entity.RepairOrder" %>
<%@ page import="com.carrepair.entity.Vehicle" %>
<%@ page import="java.util.List" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || (!"admin".equals(user.getRole()) && !"mechanic".equals(user.getRole()))) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
    
    RepairOrder repairOrder = (RepairOrder) request.getAttribute("repairOrder");
    List<Vehicle> vehicles = (List<Vehicle>) request.getAttribute("vehicles");
    if (repairOrder == null || vehicles == null) {
        response.sendRedirect(request.getContextPath() + "/repairOrder/list");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>编辑维修订单 - 汽车维修管理系统</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
</head>
<body>
    <%@ include file="../header.jsp" %>
    
    <div class="container mt-5">
        <div class="row">
            <div class="col-md-8 offset-md-2">
                <h2>编辑维修订单</h2>
                
                <form action="${pageContext.request.contextPath}/repairOrder/update" method="post">
                    <input type="hidden" name="id" value="<%= repairOrder.getId() %>">
                    <div class="form-group">
                        <label for="orderId">订单编号</label>
                        <input type="text" class="form-control" id="orderId" name="orderId" value="<%= repairOrder.getOrderId() %>" required>
                    </div>
                    <div class="form-group">
                        <label for="licensePlate">车牌号</label>
                        <select class="form-control" id="licensePlate" name="licensePlate" required>
                            <% for (Vehicle vehicle : vehicles) { %>
                            <option value="<%= vehicle.getLicensePlate() %>" <%= vehicle.getLicensePlate().equals(repairOrder.getLicensePlate()) ? "selected" : "" %>><%= vehicle.getLicensePlate() %> - <%= vehicle.getModel() %></option>
                            <% } %>
                        </select>
                    </div>
                    <div class="form-group">
                        <label for="totalAmount">维修金额</label>
                        <input type="number" step="0.01" class="form-control" id="totalAmount" name="totalAmount" value="<%= repairOrder.getTotalAmount() %>" min="0" required>
                    </div>
                    
                    <button type="submit" class="btn btn-primary">更新</button>
                    <a href="${pageContext.request.contextPath}/repairOrder/list" class="btn btn-secondary">取消</a>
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