<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.carrepair.entity.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || !"admin".equals(user.getRole())) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>添加客户 - 汽车维修管理系统</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
</head>
<body>
    <%@ include file="../header.jsp" %>
    
    <div class="container page-container">
        <div class="row">
            <div class="col-md-8 offset-md-2">
                <div class="page-header">
                    <h2 class="page-title"><i class="fas fa-user-plus"></i> 添加客户</h2>
                    <p class="page-subtitle">填写客户信息以创建新客户记录</p>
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
                        <i class="fas fa-edit"></i> 客户信息表单
                    </div>
                    <div class="card-body">
                        <form action="${pageContext.request.contextPath}/customer/add" method="post" class="form-custom">
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label for="name"><i class="fas fa-user"></i> 姓名</label>
                                        <input type="text" class="form-control" id="name" name="name" placeholder="请输入客户姓名" required>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label for="gender"><i class="fas fa-venus-mars"></i> 性别</label>
                                        <select class="form-control" id="gender" name="gender" required>
                                            <option value="男">男</option>
                                            <option value="女">女</option>
                                        </select>
                                    </div>
                                </div>
                            </div>
                            <div class="form-group">
                                <label for="idCard"><i class="fas fa-id-card"></i> 身份证号</label>
                                <input type="text" class="form-control" id="idCard" name="idCard" placeholder="请输入身份证号" required>
                            </div>
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label for="phone"><i class="fas fa-phone"></i> 联系方式</label>
                                        <input type="text" class="form-control" id="phone" name="phone" placeholder="请输入联系电话">
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label for="email"><i class="fas fa-envelope"></i> 邮箱</label>
                                        <input type="email" class="form-control" id="email" name="email" placeholder="请输入邮箱地址">
                                    </div>
                                </div>
                            </div>
                            
                            <div class="text-center mt-4">
                                <button type="submit" class="btn btn-custom btn-primary-custom">
                                    <i class="fas fa-save"></i> 保存客户
                                </button>
                                <a href="${pageContext.request.contextPath}/customer/list" class="btn btn-custom btn-secondary ml-2">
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