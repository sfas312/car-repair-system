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
</head>
<body>
    <%@ include file="../header.jsp" %>
    
    <div class="container mt-5">
        <div class="row">
            <div class="col-md-8 offset-md-2">
                <h2>编辑维修信息</h2>
                
                <form action="${pageContext.request.contextPath}/repair/update" method="post">
                    <input type="hidden" name="id" value="<%= repair.getId() %>">
                    <div class="form-group">
                        <label for="licensePlate">车牌号</label>
                        <input type="text" class="form-control" id="licensePlate" name="licensePlate" value="<%= repair.getLicensePlate() %>" required>
                    </div>
                    <div class="form-group">
                        <label for="repairId">维修编号</label>
                        <input type="text" class="form-control" id="repairId" name="repairId" value="<%= repair.getRepairId() %>" required>
                    </div>
                    <div class="form-group">
                        <label for="status">维修状态</label>
                        <select class="form-control" id="status" name="status" required>
                            <option value="待接车" <%= "待接车".equals(repair.getStatus()) ? "selected" : "" %>>待接车</option>
                            <option value="维修中" <%= "维修中".equals(repair.getStatus()) ? "selected" : "" %>>维修中</option>
                            <option value="已完成" <%= "已完成".equals(repair.getStatus()) ? "selected" : "" %>>已完成</option>
                            <option value="已取消" <%= "已取消".equals(repair.getStatus()) ? "selected" : "" %>>已取消</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label for="faultDescription">故障描述</label>
                        <textarea class="form-control" id="faultDescription" name="faultDescription" rows="3" required><%= repair.getFaultDescription() %></textarea>
                    </div>
                    
                    <button type="submit" class="btn btn-primary">更新</button>
                    <a href="${pageContext.request.contextPath}/repair/list" class="btn btn-secondary">取消</a>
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