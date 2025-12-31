<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.carrepair.entity.User" %>
<%@ page import="com.carrepair.entity.Repair" %>
<%@ page import="java.util.List" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || (!"admin".equals(user.getRole()) && !"mechanic".equals(user.getRole()))) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
    
    List<Repair> repairs = (List<Repair>) request.getAttribute("repairs");
    Integer currentPage = (Integer) request.getAttribute("currentPage");
    Integer totalPages = (Integer) request.getAttribute("totalPages");
    Integer totalCount = (Integer) request.getAttribute("totalCount");
    
    if (repairs == null) repairs = new java.util.ArrayList<>();
    if (currentPage == null) currentPage = 1;
    if (totalPages == null) totalPages = 1;
    if (totalCount == null) totalCount = 0;
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>维修信息管理 - 汽车维修管理系统</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
</head>
<body>
    <%@ include file="../header.jsp" %>
    
    <div class="container mt-5">
        <div class="row">
            <div class="col-md-12">
                <h2>维修信息管理</h2>
                
                <div class="d-flex justify-content-between align-items-center mb-3">
                    <a href="${pageContext.request.contextPath}/repair/add" class="btn btn-primary">添加维修信息</a>
                    <div>共 <%= totalCount %> 条记录</div>
                </div>
                
                <table class="table table-striped">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>车牌号</th>
                            <th>维修编号</th>
                            <th>维修状态</th>
                            <th>故障描述</th>
                            <th>创建时间</th>
                            <th>更新时间</th>
                            <th>操作</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (Repair repair : repairs) { %>
                        <tr>
                            <td><%= repair.getId() %></td>
                            <td><%= repair.getLicensePlate() %></td>
                            <td><%= repair.getRepairId() %></td>
                            <td>
                                <% if ("待接车".equals(repair.getStatus())) { %>
                                    <span class="badge badge-warning"><%= repair.getStatus() %></span>
                                <% } else if ("维修中".equals(repair.getStatus())) { %>
                                    <span class="badge badge-primary"><%= repair.getStatus() %></span>
                                <% } else if ("已完成".equals(repair.getStatus())) { %>
                                    <span class="badge badge-success"><%= repair.getStatus() %></span>
                                <% } else { %>
                                    <span class="badge badge-secondary"><%= repair.getStatus() %></span>
                                <% } %>
                            </td>
                            <td><%= repair.getFaultDescription() %></td>
                            <td><%= repair.getCreatedTime() != null ? repair.getCreatedTime() : "" %></td>
                            <td><%= repair.getUpdatedTime() != null ? repair.getUpdatedTime() : "" %></td>
                            <td>
                                <a href="${pageContext.request.contextPath}/repair/view?id=<%= repair.getId() %>" class="btn btn-info btn-sm">查看</a>
                                <a href="${pageContext.request.contextPath}/repair/edit?id=<%= repair.getId() %>" class="btn btn-primary btn-sm">编辑</a>
                                <a href="javascript:if(confirm('确定要删除吗？')) location.href='${pageContext.request.contextPath}/repair/delete?id=<%= repair.getId() %>'" class="btn btn-danger btn-sm">删除</a>
                            </td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
                
                <!-- 分页 -->
                <nav aria-label="维修信息列表分页">
                    <ul class="pagination justify-content-center">
                        <li class="page-item <%= currentPage <= 1 ? "disabled" : "" %>">
                            <a class="page-link" href="${pageContext.request.contextPath}/repair/list?page=1">首页</a>
                        </li>
                        <li class="page-item <%= currentPage <= 1 ? "disabled" : "" %>">
                            <a class="page-link" href="${pageContext.request.contextPath}/repair/list?page=<%= currentPage - 1 %>">上一页</a>
                        </li>
                        
                        <% 
                            int startPage = Math.max(1, currentPage - 2);
                            int endPage = Math.min(totalPages, currentPage + 2);
                        %>
                        
                        <% for (int i = startPage; i <= endPage; i++) { %>
                        <li class="page-item <%= i == currentPage ? "active" : "" %>">
                            <a class="page-link" href="${pageContext.request.contextPath}/repair/list?page=<%= i %>"><%= i %></a>
                        </li>
                        <% } %>
                        
                        <li class="page-item <%= currentPage >= totalPages ? "disabled" : "" %>">
                            <a class="page-link" href="${pageContext.request.contextPath}/repair/list?page=<%= currentPage + 1 %>">下一页</a>
                        </li>
                        <li class="page-item <%= currentPage >= totalPages ? "disabled" : "" %>">
                            <a class="page-link" href="${pageContext.request.contextPath}/repair/list?page=<%= totalPages %>">末页</a>
                        </li>
                    </ul>
                </nav>
            </div>
        </div>
    </div>
    
    <%@ include file="../footer.jsp" %>
</body>
</html>