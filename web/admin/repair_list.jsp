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
    
    <div class="container page-container">
        <div class="page-header d-flex justify-content-between align-items-center">
            <div>
                <h2 class="page-title"><i class="fas fa-tools"></i> 维修信息管理</h2>
                <p class="page-subtitle">管理所有维修记录信息</p>
            </div>
            <a href="${pageContext.request.contextPath}/repair/add" class="btn btn-custom btn-primary-custom">
                <i class="fas fa-plus"></i> 添加维修记录
            </a>
        </div>
        
        <div class="card card-custom animate-fade-in">
            <div class="card-header d-flex justify-content-between align-items-center">
                <span><i class="fas fa-wrench"></i> 维修记录列表</span>
                <span class="badge badge-light">共 <%= totalCount %> 条记录</span>
            </div>
            <div class="card-body p-0">
                <div class="table-responsive">
                    <table class="table table-custom mb-0">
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
                            <% if (repairs.isEmpty()) { %>
                            <tr>
                                <td colspan="8" class="text-center py-5">
                                    <div class="empty-state">
                                        <i class="fas fa-inbox"></i>
                                        <h5>暂无维修记录</h5>
                                        <p>点击上方按钮添加新记录</p>
                                    </div>
                                </td>
                            </tr>
                            <% } %>
                            <% for (Repair repair : repairs) { %>
                            <tr>
                                <td><%= repair.getId() %></td>
                                <td><span class="badge badge-dark"><i class="fas fa-car"></i> <%= repair.getLicensePlate() %></span></td>
                                <td><strong><%= repair.getRepairId() %></strong></td>
                                <td>
                                    <% if ("待接车".equals(repair.getStatus())) { %>
                                        <span class="status-badge pending"><i class="fas fa-clock"></i> <%= repair.getStatus() %></span>
                                    <% } else if ("维修中".equals(repair.getStatus())) { %>
                                        <span class="status-badge in-progress"><i class="fas fa-wrench"></i> <%= repair.getStatus() %></span>
                                    <% } else if ("已完成".equals(repair.getStatus())) { %>
                                        <span class="status-badge completed"><i class="fas fa-check"></i> <%= repair.getStatus() %></span>
                                    <% } else { %>
                                        <span class="status-badge"><%= repair.getStatus() %></span>
                                    <% } %>
                                </td>
                                <td><%= repair.getFaultDescription() != null ? repair.getFaultDescription() : "-" %></td>
                                <td><%= repair.getCreatedTime() != null ? repair.getCreatedTime() : "-" %></td>
                                <td><%= repair.getUpdatedTime() != null ? repair.getUpdatedTime() : "-" %></td>
                                <td>
                                    <div class="btn-action-group">
                                        <a href="${pageContext.request.contextPath}/repair/view?id=<%= repair.getId() %>" class="btn-action view" title="查看"><i class="fas fa-eye"></i></a>
                                        <a href="${pageContext.request.contextPath}/repair/edit?id=<%= repair.getId() %>" class="btn-action edit" title="编辑"><i class="fas fa-edit"></i></a>
                                        <a href="javascript:if(confirm('确定要删除吗？')) location.href='${pageContext.request.contextPath}/repair/delete?id=<%= repair.getId() %>'" class="btn-action delete" title="删除"><i class="fas fa-trash"></i></a>
                                    </div>
                                </td>
                            </tr>
                            <% } %>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
                
        <!-- 分页 -->
        <nav aria-label="维修信息列表分页" class="mt-4">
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
    
    <%@ include file="../footer.jsp" %>
</body>
</html>