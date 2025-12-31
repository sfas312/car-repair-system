<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.carrepair.entity.User" %>
<%@ page import="com.carrepair.entity.Mechanic" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || !"admin".equals(user.getRole())) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
    
    Mechanic mechanic = (Mechanic) request.getAttribute("mechanic");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>编辑维修人员 - 汽车维修管理系统</title>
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
                    <h2 class="page-title"><i class="fas fa-user-edit"></i> 编辑维修人员</h2>
                    <p class="page-subtitle">修改维修人员信息</p>
                </div>
                
                <% if (request.getAttribute("error") != null) { %>
                <div class="alert alert-danger alert-dismissible fade show" role="alert">
                    <i class="fas fa-exclamation-circle"></i> <%= request.getAttribute("error") %>
                    <button type="button" class="close" data-dismiss="alert" aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>
                </div>
                <% } %>
                
                <% if (mechanic != null) { %>
                <div class="card card-custom animate-fade-in">
                    <div class="card-header">
                        <i class="fas fa-edit"></i> 维修人员信息表单
                    </div>
                    <div class="card-body">
                        <form action="${pageContext.request.contextPath}/mechanic/update" method="post" class="form-custom">
                            <input type="hidden" name="id" value="<%= mechanic.getId() %>">
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label for="employeeId"><i class="fas fa-id-badge"></i> 工号</label>
                                        <input type="text" class="form-control" id="employeeId" name="employeeId" 
                                               value="<%= mechanic.getEmployeeId() %>" required>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label for="name"><i class="fas fa-user"></i> 姓名</label>
                                        <input type="text" class="form-control" id="name" name="name" 
                                               value="<%= mechanic.getName() %>" required>
                                    </div>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label for="gender"><i class="fas fa-venus-mars"></i> 性别</label>
                                        <select class="form-control" id="gender" name="gender" required>
                                            <option value="男" <%= "男".equals(mechanic.getGender()) ? "selected" : "" %>>男</option>
                                            <option value="女" <%= "女".equals(mechanic.getGender()) ? "selected" : "" %>>女</option>
                                        </select>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label for="idCard"><i class="fas fa-id-card"></i> 身份证号</label>
                                        <input type="text" class="form-control" id="idCard" name="idCard" 
                                               value="<%= mechanic.getIdCard() %>" required>
                                    </div>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label for="experienceYears"><i class="fas fa-briefcase"></i> 工龄</label>
                                        <input type="number" class="form-control" id="experienceYears" name="experienceYears" 
                                               min="0" value="<%= mechanic.getExperienceYears() %>" required>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label for="phone"><i class="fas fa-phone"></i> 联系方式</label>
                                        <input type="text" class="form-control" id="phone" name="phone" 
                                               value="<%= mechanic.getPhone() != null ? mechanic.getPhone() : "" %>">
                                    </div>
                                </div>
                            </div>
                            
                            <div class="text-center mt-4">
                                <button type="submit" class="btn btn-custom btn-primary-custom">
                                    <i class="fas fa-save"></i> 保存修改
                                </button>
                                <a href="${pageContext.request.contextPath}/mechanic/list" class="btn btn-custom btn-secondary ml-2">
                                    <i class="fas fa-times"></i> 取消
                                </a>
                            </div>
                        </form>
                    </div>
                </div>
                <% } else { %>
                <div class="alert alert-warning">
                    <i class="fas fa-exclamation-triangle"></i> 未找到维修人员信息
                </div>
                <a href="${pageContext.request.contextPath}/mechanic/list" class="btn btn-custom btn-secondary">
                    <i class="fas fa-arrow-left"></i> 返回列表
                </a>
                <% } %>
            </div>
        </div>
    </div>
    
    <%@ include file="../footer.jsp" %>
</body>
</html>
