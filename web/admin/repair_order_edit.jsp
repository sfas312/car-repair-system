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
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/@fortawesome/fontawesome-free@5.15.4/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <%@ include file="../header.jsp" %>
    
    <div class="container page-container">
        <div class="row">
            <div class="col-md-8 offset-md-2">
                <div class="page-header">
                    <h2 class="page-title"><i class="fas fa-clipboard-list"></i> 编辑维修订单</h2>
                    <p class="page-subtitle">修改订单信息</p>
                </div>
                
                <% if (request.getAttribute("error") != null) { %>
                <div class="alert alert-danger alert-dismissible fade show" role="alert">
                    <i class="fas fa-exclamation-circle"></i> <%= request.getAttribute("error") %>
                    <button type="button" class="close" data-dismiss="alert" aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>
                </div>
                <% } %>
                
                <div class="card card-custom animate-fade-in">
                    <div class="card-header">
                        <i class="fas fa-edit"></i> 订单信息表单
                    </div>
                    <div class="card-body">
                        <form action="${pageContext.request.contextPath}/repairOrder/update" method="post" class="form-custom">
                            <input type="hidden" name="id" value="<%= repairOrder.getId() %>">
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label for="orderId"><i class="fas fa-hashtag"></i> 订单编号</label>
                                        <input type="text" class="form-control" id="orderId" name="orderId" value="<%= repairOrder.getOrderId() %>" required>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label for="licensePlate"><i class="fas fa-car"></i> 车牌号</label>
                                        <select class="form-control" id="licensePlate" name="licensePlate" required>
                                            <% for (Vehicle vehicle : vehicles) { %>
                                            <option value="<%= vehicle.getLicensePlate() %>" <%= vehicle.getLicensePlate().equals(repairOrder.getLicensePlate()) ? "selected" : "" %>><%= vehicle.getLicensePlate() %> - <%= vehicle.getModel() %></option>
                                            <% } %>
                                        </select>
                                    </div>
                                </div>
                            </div>
                            <div class="form-group">
                                <label for="totalAmount"><i class="fas fa-yen-sign"></i> 维修金额</label>
                                <input type="number" step="0.01" class="form-control" id="totalAmount" name="totalAmount" value="<%= repairOrder.getTotalAmount() %>" min="0" required>
                            </div>
                            
                            <div class="text-center mt-4">
                                <button type="submit" class="btn btn-custom btn-primary-custom">
                                    <i class="fas fa-save"></i> 保存修改
                                </button>
                                <a href="${pageContext.request.contextPath}/repairOrder/list" class="btn btn-custom btn-secondary ml-2">
                                    <i class="fas fa-times"></i> 取消
                                </a>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <%@ include file="../footer.jsp" %>
</body>
</html>