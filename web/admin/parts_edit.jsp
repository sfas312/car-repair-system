<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.carrepair.entity.User" %>
<%@ page import="com.carrepair.entity.PartsInventory" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || (!"admin".equals(user.getRole()) && !"mechanic".equals(user.getRole()))) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
    
    PartsInventory part = (PartsInventory) request.getAttribute("part");
    if (part == null) {
        response.sendRedirect(request.getContextPath() + "/parts/list");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>编辑零件 - 汽车维修管理系统</title>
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
                    <h2 class="page-title"><i class="fas fa-cogs"></i> 编辑零件</h2>
                    <p class="page-subtitle">修改零件信息</p>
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
                        <i class="fas fa-edit"></i> 零件信息表单
                    </div>
                    <div class="card-body">
                        <form action="${pageContext.request.contextPath}/parts/update" method="post" class="form-custom">
                            <input type="hidden" name="id" value="<%= part.getId() %>">
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label for="partNumber"><i class="fas fa-hashtag"></i> 零件编号</label>
                                        <input type="text" class="form-control" id="partNumber" name="partNumber" value="<%= part.getPartNumber() %>" required>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label for="partName"><i class="fas fa-cog"></i> 零件名称</label>
                                        <input type="text" class="form-control" id="partName" name="partName" value="<%= part.getPartName() %>" required>
                                    </div>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label for="remainingQuantity"><i class="fas fa-sort-numeric-up"></i> 剩余数量</label>
                                        <input type="number" class="form-control" id="remainingQuantity" name="remainingQuantity" value="<%= part.getRemainingQuantity() %>" min="0" required>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label for="category"><i class="fas fa-tags"></i> 分类</label>
                                        <input type="text" class="form-control" id="category" name="category" value="<%= part.getCategory() %>">
                                    </div>
                                </div>
                            </div>
                            <div class="form-group">
                                <label for="description"><i class="fas fa-align-left"></i> 简介</label>
                                <textarea class="form-control" id="description" name="description" rows="3"><%= part.getDescription() %></textarea>
                            </div>
                            
                            <div class="text-center mt-4">
                                <button type="submit" class="btn btn-custom btn-primary-custom">
                                    <i class="fas fa-save"></i> 保存修改
                                </button>
                                <a href="${pageContext.request.contextPath}/parts/list" class="btn btn-custom btn-secondary ml-2">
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