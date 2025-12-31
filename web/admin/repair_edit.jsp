<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.carrepair.entity.User" %>
<%@ page import="com.carrepair.entity.Repair" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || (!"admin".equals(user.getRole()) && !"mechanic".equals(user.getRole()))) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
    
    Repair repair = (Repair) request.getAttribute("repair");
    if (repair == null) {
        response.sendRedirect(request.getContextPath() + "/repair/list");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>编辑维修信息 - 汽车维修管理系统</title>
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
                    <h2 class="page-title"><i class="fas fa-wrench"></i> 编辑维修信息</h2>
                    <p class="page-subtitle">修改维修记录信息</p>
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
                        <i class="fas fa-edit"></i> 维修信息表单
                    </div>
                    <div class="card-body">
                        <form action="${pageContext.request.contextPath}/repair/update" method="post" class="form-custom">
                            <input type="hidden" name="id" value="<%= repair.getId() %>">
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label for="licensePlate"><i class="fas fa-id-badge"></i> 车牌号</label>
                                        <input type="text" class="form-control" id="licensePlate" name="licensePlate" value="<%= repair.getLicensePlate() %>" required>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label for="repairId"><i class="fas fa-hashtag"></i> 维修编号</label>
                                        <input type="text" class="form-control" id="repairId" name="repairId" value="<%= repair.getRepairId() %>" required>
                                    </div>
                                </div>
                            </div>
                            <div class="form-group">
                                <label for="status"><i class="fas fa-tasks"></i> 维修状态</label>
                                <select class="form-control" id="status" name="status" required>
                                    <option value="待接车" <%= "待接车".equals(repair.getStatus()) ? "selected" : "" %>>待接车</option>
                                    <option value="维修中" <%= "维修中".equals(repair.getStatus()) ? "selected" : "" %>>维修中</option>
                                    <option value="已完成" <%= "已完成".equals(repair.getStatus()) ? "selected" : "" %>>已完成</option>
                                    <option value="已取消" <%= "已取消".equals(repair.getStatus()) ? "selected" : "" %>>已取消</option>
                                </select>
                            </div>
                            <div class="form-group">
                                <label for="faultDescription"><i class="fas fa-exclamation-triangle"></i> 故障描述</label>
                                <textarea class="form-control" id="faultDescription" name="faultDescription" rows="4" required><%= repair.getFaultDescription() %></textarea>
                            </div>
                            
                            <div class="text-center mt-4">
                                <button type="submit" class="btn btn-custom btn-primary-custom">
                                    <i class="fas fa-save"></i> 保存修改
                                </button>
                                <a href="${pageContext.request.contextPath}/repair/list" class="btn btn-custom btn-secondary ml-2">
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