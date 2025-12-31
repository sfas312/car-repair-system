<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.carrepair.entity.User" %>
<%@ page import="com.carrepair.entity.Vehicle" %>
<%@ page import="java.util.List" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || (!"admin".equals(user.getRole()) && !"mechanic".equals(user.getRole()))) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
    
    List<Vehicle> vehicles = (List<Vehicle>) request.getAttribute("vehicles");
    if (vehicles == null) vehicles = new java.util.ArrayList<>();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>添加维修订单 - 汽车维修管理系统</title>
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
                    <h2 class="page-title"><i class="fas fa-clipboard-list"></i> 添加维修订单</h2>
                    <p class="page-subtitle">创建新的维修订单</p>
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
                        <form action="${pageContext.request.contextPath}/repairOrder/add" method="post" class="form-custom">
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label for="orderId"><i class="fas fa-hashtag"></i> 订单编号</label>
                                        <input type="text" class="form-control" id="orderId" name="orderId" placeholder="请输入订单编号" required>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label for="licensePlate"><i class="fas fa-car"></i> 车牌号</label>
                                        <select class="form-control" id="licensePlate" name="licensePlate" required>
                                            <% for (Vehicle vehicle : vehicles) { %>
                                            <option value="<%= vehicle.getLicensePlate() %>"><%= vehicle.getLicensePlate() %> - <%= vehicle.getModel() %></option>
                                            <% } %>
                                        </select>
                                    </div>
                                </div>
                            </div>
                            <div class="form-group">
                                <label for="totalAmount"><i class="fas fa-yen-sign"></i> 维修金额</label>
                                <input type="number" step="0.01" class="form-control" id="totalAmount" name="totalAmount" min="0" placeholder="请输入维修金额" required>
                            </div>
                            
                            <div class="text-center mt-4">
                                <button type="submit" class="btn btn-custom btn-primary-custom">
                                    <i class="fas fa-save"></i> 添加订单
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