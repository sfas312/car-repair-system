<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.carrepair.entity.User" %>
<%@ page import="com.carrepair.entity.Vehicle" %>
<%@ page import="com.carrepair.entity.Customer" %>
<%@ page import="java.util.List" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || (!"admin".equals(user.getRole()) && !"mechanic".equals(user.getRole()))) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
    
    Vehicle vehicle = (Vehicle) request.getAttribute("vehicle");
    List<Customer> customers = (List<Customer>) request.getAttribute("customers");
    if (vehicle == null || customers == null) {
        response.sendRedirect(request.getContextPath() + "/vehicle/list");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>编辑车辆 - 汽车维修管理系统</title>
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
                    <h2 class="page-title"><i class="fas fa-car"></i> 编辑车辆</h2>
                    <p class="page-subtitle">修改车辆信息</p>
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
                        <i class="fas fa-edit"></i> 车辆信息表单
                    </div>
                    <div class="card-body">
                        <form action="${pageContext.request.contextPath}/vehicle/update" method="post" class="form-custom">
                            <input type="hidden" name="id" value="<%= vehicle.getId() %>">
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label for="model"><i class="fas fa-car-side"></i> 车辆型号</label>
                                        <input type="text" class="form-control" id="model" name="model" value="<%= vehicle.getModel() %>" required>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label for="licensePlate"><i class="fas fa-id-badge"></i> 车牌号</label>
                                        <input type="text" class="form-control" id="licensePlate" name="licensePlate" value="<%= vehicle.getLicensePlate() %>" required>
                                    </div>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label for="color"><i class="fas fa-palette"></i> 颜色</label>
                                        <input type="text" class="form-control" id="color" name="color" value="<%= vehicle.getColor() %>">
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label for="customerId"><i class="fas fa-user"></i> 所属客户</label>
                                        <select class="form-control" id="customerId" name="customerId" required>
                                            <% for (Customer customer : customers) { %>
                                            <option value="<%= customer.getId() %>" <%= customer.getId() == vehicle.getCustomerId() ? "selected" : "" %>><%= customer.getName() %> (<%= customer.getIdCard() %>)</option>
                                            <% } %>
                                        </select>
                                    </div>
                                </div>
                            </div>
                            
                            <div class="text-center mt-4">
                                <button type="submit" class="btn btn-custom btn-primary-custom">
                                    <i class="fas fa-save"></i> 保存修改
                                </button>
                                <a href="${pageContext.request.contextPath}/vehicle/list" class="btn btn-custom btn-secondary ml-2">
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