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
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/@fortawesome/fontawesome-free@5.15.4/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <%@ include file="../header.jsp" %>
    
    <div class="container page-container">
        <div class="row">
            <div class="col-md-10 offset-md-1">
                <div class="page-header">
                    <h2 class="page-title"><i class="fas fa-clipboard-list"></i> 订单详情</h2>
                    <p class="page-subtitle">查看维修订单详细信息</p>
                </div>
                
                <div class="card card-custom mb-4 animate-fade-in">
                    <div class="card-header">
                        <i class="fas fa-file-invoice"></i> 订单信息
                    </div>
                    <div class="card-body">
                        <div class="row">
                            <div class="col-md-6">
                                <div class="info-item">
                                    <label><i class="fas fa-hashtag"></i> ID</label>
                                    <p><%= repairOrder.getId() %></p>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="info-item">
                                    <label><i class="fas fa-file-alt"></i> 订单编号</label>
                                    <p><span class="badge badge-primary"><%= repairOrder.getOrderId() %></span></p>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="info-item">
                                    <label><i class="fas fa-car"></i> 车牌号</label>
                                    <p><span class="badge badge-dark"><%= repairOrder.getLicensePlate() %></span></p>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="info-item">
                                    <label><i class="fas fa-yen-sign"></i> 维修金额</label>
                                    <p><strong class="text-danger">￥<%= String.format("%.2f", repairOrder.getTotalAmount()) %></strong></p>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="info-item">
                                    <label><i class="fas fa-calendar-alt"></i> 维修时间</label>
                                    <p><%= repairOrder.getRepairTime() != null ? repairOrder.getRepairTime() : "-" %></p>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="info-item">
                                    <label><i class="fas fa-clock"></i> 创建时间</label>
                                    <p><%= repairOrder.getCreatedTime() != null ? repairOrder.getCreatedTime() : "-" %></p>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                
                <div class="card card-custom animate-fade-in">
                    <div class="card-header">
                        <i class="fas fa-list-alt"></i> 订单明细
                    </div>
                    <div class="card-body p-0">
                        <table class="table table-custom mb-0">
                            <thead>
                                <tr>
                                    <th><i class="fas fa-hashtag"></i> ID</th>
                                    <th><i class="fas fa-cogs"></i> 零件名称</th>
                                    <th><i class="fas fa-sort-numeric-up"></i> 数量</th>
                                    <th><i class="fas fa-tag"></i> 单价</th>
                                    <th><i class="fas fa-money-bill-wave"></i> 总价</th>
                                </tr>
                            </thead>
                            <tbody>
                                <% for (OrderDetail detail : orderDetails) { %>
                                <tr>
                                    <td><span class="badge badge-secondary"><%= detail.getId() %></span></td>
                                    <td><strong><%= detail.getPartName() %></strong></td>
                                    <td><span class="badge badge-info"><%= detail.getQuantity() %></span></td>
                                    <td>￥<%= String.format("%.2f", detail.getUnitPrice()) %></td>
                                    <td><strong class="text-primary">￥<%= String.format("%.2f", detail.getTotalPrice()) %></strong></td>
                                </tr>
                                <% } %>
                                <% if (orderDetails.isEmpty()) { %>
                                <tr>
                                    <td colspan="5">
                                        <div class="empty-state">
                                            <i class="fas fa-inbox"></i>
                                            <p>暂无订单明细</p>
                                        </div>
                                    </td>
                                </tr>
                                <% } %>
                            </tbody>
                        </table>
                    </div>
                </div>
                
                <div class="text-center mt-4">
                    <a href="${pageContext.request.contextPath}/repairOrder/list" class="btn btn-custom btn-secondary">
                        <i class="fas fa-arrow-left"></i> 返回列表
                    </a>
                    <% if ("admin".equals(user.getRole())) { %>
                    <a href="${pageContext.request.contextPath}/repairOrder/edit?id=<%= repairOrder.getId() %>" class="btn btn-custom btn-primary-custom ml-2">
                        <i class="fas fa-edit"></i> 编辑订单
                    </a>
                    <% } %>
                </div>
            </div>
        </div>
    </div>
    
    <style>
        .info-item { margin-bottom: 20px; }
        .info-item label { font-weight: 600; color: #757575; font-size: 0.85rem; margin-bottom: 5px; display: block; }
        .info-item label i { color: var(--primary-color); margin-right: 5px; }
        .info-item p { font-size: 1rem; color: #212121; margin: 0; }
    </style>
    
    <%@ include file="../footer.jsp" %>
</body>
</html>