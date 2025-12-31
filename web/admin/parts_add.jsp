<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.carrepair.entity.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || (!"admin".equals(user.getRole()) && !"mechanic".equals(user.getRole()))) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>添加零件 - 汽车维修管理系统</title>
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
                    <h2 class="page-title"><i class="fas fa-cogs"></i> 添加零件</h2>
                    <p class="page-subtitle">添加新的零件库存</p>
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
                        <form action="${pageContext.request.contextPath}/parts/add" method="post" class="form-custom">
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label for="partNumber"><i class="fas fa-hashtag"></i> 零件编号</label>
                                        <input type="text" class="form-control" id="partNumber" name="partNumber" placeholder="请输入零件编号" required>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label for="partName"><i class="fas fa-cog"></i> 零件名称</label>
                                        <input type="text" class="form-control" id="partName" name="partName" placeholder="请输入零件名称" required>
                                    </div>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label for="remainingQuantity"><i class="fas fa-sort-numeric-up"></i> 剩余数量</label>
                                        <input type="number" class="form-control" id="remainingQuantity" name="remainingQuantity" min="0" placeholder="请输入数量" required>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label for="category"><i class="fas fa-tags"></i> 分类</label>
                                        <input type="text" class="form-control" id="category" name="category" placeholder="请输入分类">
                                    </div>
                                </div>
                            </div>
                            <div class="form-group">
                                <label for="description"><i class="fas fa-align-left"></i> 简介</label>
                                <textarea class="form-control" id="description" name="description" rows="3" placeholder="请输入零件简介..."></textarea>
                            </div>
                            
                            <div class="text-center mt-4">
                                <button type="submit" class="btn btn-custom btn-primary-custom">
                                    <i class="fas fa-save"></i> 添加零件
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