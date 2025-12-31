<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.carrepair.entity.User" %>
<%@ page import="com.carrepair.entity.PartsInventory" %>
<%@ page import="java.util.List" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || (!"admin".equals(user.getRole()) && !"mechanic".equals(user.getRole()))) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
    
    List<PartsInventory> parts = (List<PartsInventory>) request.getAttribute("parts");
    Integer currentPage = (Integer) request.getAttribute("currentPage");
    Integer totalPages = (Integer) request.getAttribute("totalPages");
    Integer totalCount = (Integer) request.getAttribute("totalCount");
    
    if (parts == null) parts = new java.util.ArrayList<>();
    if (currentPage == null) currentPage = 1;
    if (totalPages == null) totalPages = 1;
    if (totalCount == null) totalCount = 0;
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>零件库存管理 - 汽车维修管理系统</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
</head>
<body>
    <%@ include file="../header.jsp" %>
    
    <div class="container page-container">
        <div class="page-header d-flex justify-content-between align-items-center">
            <div>
                <h2 class="page-title"><i class="fas fa-cogs"></i> 零件库存管理</h2>
                <p class="page-subtitle">管理所有零件库存信息</p>
            </div>
            <a href="${pageContext.request.contextPath}/parts/add" class="btn btn-custom btn-primary-custom">
                <i class="fas fa-plus"></i> 添加零件
            </a>
        </div>
        
        <div class="card card-custom animate-fade-in">
            <div class="card-header d-flex justify-content-between align-items-center">
                <span><i class="fas fa-boxes"></i> 零件列表</span>
                <span class="badge badge-light">共 <%= totalCount %> 条记录</span>
            </div>
            <div class="card-body p-0">
                <div class="table-responsive">
                    <table class="table table-custom mb-0">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>零件编号</th>
                                <th>零件名称</th>
                                <th>剩余数量</th>
                                <th>分类</th>
                                <th>简介</th>
                                <th>创建时间</th>
                                <th>操作</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% if (parts.isEmpty()) { %>
                            <tr>
                                <td colspan="8" class="text-center py-5">
                                    <div class="empty-state">
                                        <i class="fas fa-inbox"></i>
                                        <h5>暂无零件数据</h5>
                                        <p>点击上方按钮添加新零件</p>
                                    </div>
                                </td>
                            </tr>
                            <% } %>
                            <% for (PartsInventory part : parts) { %>
                            <tr>
                                <td><%= part.getId() %></td>
                                <td><strong><%= part.getPartNumber() %></strong></td>
                                <td><%= part.getPartName() %></td>
                                <td>
                                    <% if (part.getRemainingQuantity() <= 10) { %>
                                        <span class="badge badge-danger"><%= part.getRemainingQuantity() %> <i class="fas fa-exclamation-triangle"></i></span>
                                    <% } else if (part.getRemainingQuantity() <= 50) { %>
                                        <span class="badge badge-warning"><%= part.getRemainingQuantity() %></span>
                                    <% } else { %>
                                        <span class="badge badge-success"><%= part.getRemainingQuantity() %></span>
                                    <% } %>
                                </td>
                                <td><span class="badge badge-secondary"><%= part.getCategory() %></span></td>
                                <td><%= part.getDescription() != null ? part.getDescription() : "-" %></td>
                                <td><%= part.getCreatedTime() != null ? part.getCreatedTime() : "-" %></td>
                                <td>
                                    <div class="btn-action-group">
                                        <a href="${pageContext.request.contextPath}/parts/view?id=<%= part.getId() %>" class="btn-action view" title="查看"><i class="fas fa-eye"></i></a>
                                        <a href="${pageContext.request.contextPath}/parts/edit?id=<%= part.getId() %>" class="btn-action edit" title="编辑"><i class="fas fa-edit"></i></a>
                                        <a href="javascript:if(confirm('确定要删除吗？')) location.href='${pageContext.request.contextPath}/parts/delete?id=<%= part.getId() %>'" class="btn-action delete" title="删除"><i class="fas fa-trash"></i></a>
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
        <nav aria-label="零件库存列表分页" class="mt-4">
            <ul class="pagination justify-content-center">
                        <li class="page-item <%= currentPage <= 1 ? "disabled" : "" %>">
                            <a class="page-link" href="${pageContext.request.contextPath}/parts/list?page=1">首页</a>
                        </li>
                        <li class="page-item <%= currentPage <= 1 ? "disabled" : "" %>">
                            <a class="page-link" href="${pageContext.request.contextPath}/parts/list?page=<%= currentPage - 1 %>">上一页</a>
                        </li>
                        
                        <% 
                            int startPage = Math.max(1, currentPage - 2);
                            int endPage = Math.min(totalPages, currentPage + 2);
                        %>
                        
                        <% for (int i = startPage; i <= endPage; i++) { %>
                        <li class="page-item <%= i == currentPage ? "active" : "" %>">
                            <a class="page-link" href="${pageContext.request.contextPath}/parts/list?page=<%= i %>"><%= i %></a>
                        </li>
                        <% } %>
                        
                        <li class="page-item <%= currentPage >= totalPages ? "disabled" : "" %>">
                            <a class="page-link" href="${pageContext.request.contextPath}/parts/list?page=<%= currentPage + 1 %>">下一页</a>
                        </li>
                        <li class="page-item <%= currentPage >= totalPages ? "disabled" : "" %>">
                            <a class="page-link" href="${pageContext.request.contextPath}/parts/list?page=<%= totalPages %>">末页</a>
                        </li>
            </ul>
        </nav>
    </div>
    
    <%@ include file="../footer.jsp" %>
</body>
</html>