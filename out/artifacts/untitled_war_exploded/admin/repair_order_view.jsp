<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.carrepair.entity.User" %>
<%@ page import="com.carrepair.entity.RepairOrder" %>
<%@ page import="com.carrepair.entity.OrderDetail" %>
<%@ page import="java.util.List" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || (!"admin".equals(user.getRole()) && !"mechanic".equals(user.getRole()))) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
    
    RepairOrder repairOrder = (RepairOrder) request.getAttribute("repairOrder");
    if (repairOrder == null) {
        response.sendRedirect(request.getContextPath() + "/repairOrder/list");
        return;
    }
    
    List<OrderDetail> orderDetails = repairOrder.getOrderDetails();
    if (orderDetails == null) orderDetails = new java.util.ArrayList<>();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>查看维修订单 - 汽车维修管理系统</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
</head>
<body>
    <%@ include file="../header.jsp" %>
    
    <div class="container mt-5">
        <div class="row">
            <div class="col-md-10 offset-md-1">
                <h2>查看维修订单</h2>
                
                <div class="card mb-4">
                    <div class="card-body">
                        <table class="table table-borderless">
                            <tr>
                                <th>ID:</th>
                                <td><%= repairOrder.getId() %></td>
                                <th>订单编号:</th>
                                <td><%= repairOrder.getOrderId() %></td>
                            </tr>
                            <tr>
                                <th>车牌号:</th>
                                <td><%= repairOrder.getLicensePlate() %></td>
                                <th>维修金额:</th>
                                <td>¥<%= String.format("%.2f", repairOrder.getTotalAmount()) %></td>
                            </tr>
                            <tr>
                                <th>维修时间:</th>
                                <td><%= repairOrder.getRepairTime() != null ? repairOrder.getRepairTime() : "" %></td>
                                <th>创建时间:</th>
                                <td><%= repairOrder.getCreatedTime() != null ? repairOrder.getCreatedTime() : "" %></td>
                            </tr>
                        </table>
                    </div>
                </div>
                
                <h3>订单明细</h3>
                <table class="table table-striped">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>零件名称</th>
                            <th>数量</th>
                            <th>单价</th>
                            <th>总价</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (OrderDetail detail : orderDetails) { %>
                        <tr>
                            <td><%= detail.getId() %></td>
                            <td><%= detail.getPartName() %></td>
                            <td><%= detail.getQuantity() %></td>
                            <td>¥<%= String.format("%.2f", detail.getUnitPrice()) %></td>
                            <td>¥<%= String.format("%.2f", detail.getTotalPrice()) %></td>
                        </tr>
                        <% } %>
                        <% if (orderDetails.isEmpty()) { %>
                        <tr>
                            <td colspan="5" class="text-center">暂无订单明细</td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
                
                <div class="mt-3">
                    <a href="${pageContext.request.contextPath}/repairOrder/list" class="btn btn-secondary">返回列表</a>
                    <% if ("admin".equals(user.getRole())) { %>
                    <a href="${pageContext.request.contextPath}/repairOrder/edit?id=<%= repairOrder.getId() %>" class="btn btn-primary">编辑</a>
                    <% } %>
                </div>
            </div>
        </div>
    </div>
    
    <%@ include file="../footer.jsp" %>
</body>
</html>