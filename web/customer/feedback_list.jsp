<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.carrepair.entity.User" %>
<%@ page import="com.carrepair.entity.CustomerFeedback" %>
<%@ page import="java.util.List" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || !"customer".equals(user.getRole())) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
    
    List<CustomerFeedback> feedbacks = (List<CustomerFeedback>) request.getAttribute("feedbacks");
    Integer currentPage = (Integer) request.getAttribute("currentPage");
    Integer totalPages = (Integer) request.getAttribute("totalPages");
    Integer totalCount = (Integer) request.getAttribute("totalCount");
    
    if (feedbacks == null) feedbacks = new java.util.ArrayList<>();
    if (currentPage == null) currentPage = 1;
    if (totalPages == null) totalPages = 1;
    if (totalCount == null) totalCount = 0;
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>我的反馈 - 汽车维修管理系统</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/@fortawesome/fontawesome-free@5.15.4/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <%@ include file="../header.jsp" %>
    
    <div class="container page-container">
        <div class="page-header">
            <h2 class="page-title"><i class="fas fa-comments"></i> 我的反馈</h2>
            <p class="page-subtitle">查看和管理您提交的服务反馈</p>
        </div>
        
        <div class="d-flex justify-content-between align-items-center mb-4">
            <a href="${pageContext.request.contextPath}/feedback/add" class="btn btn-custom btn-primary-custom">
                <i class="fas fa-plus-circle"></i> 添加反馈
            </a>
            <div class="badge badge-info p-2"><i class="fas fa-list"></i> 共 <%= totalCount %> 条记录</div>
        </div>
        
        <div class="card card-custom animate-fade-in">
            <div class="card-header">
                <i class="fas fa-list-alt"></i> 反馈列表
            </div>
            <div class="card-body p-0">
                <% if (feedbacks.isEmpty()) { %>
                <div class="empty-state">
                    <i class="fas fa-comment-slash"></i>
                    <p>您还没有提交任何反馈</p>
                    <a href="${pageContext.request.contextPath}/feedback/add" class="btn btn-custom btn-primary-custom">
                        <i class="fas fa-plus"></i> 添加第一条反馈
                    </a>
                </div>
                <% } else { %>
                <table class="table table-custom mb-0">
                    <thead>
                        <tr>
                            <th><i class="fas fa-hashtag"></i> ID</th>
                            <th><i class="fas fa-comment"></i> 留言内容</th>
                            <th><i class="fas fa-star"></i> 满意度</th>
                            <th><i class="fas fa-clock"></i> 创建时间</th>
                            <th><i class="fas fa-cogs"></i> 操作</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (CustomerFeedback feedback : feedbacks) { %>
                        <tr>
                            <td><span class="badge badge-secondary">#<%= feedback.getId() %></span></td>
                            <td>
                                <div class="text-truncate" style="max-width: 300px;" title="<%= feedback.getMessage() != null ? feedback.getMessage() : "" %>">
                                    <%= feedback.getMessage() != null ? feedback.getMessage() : "" %>
                                </div>
                            </td>
                            <td>
                                <div class="rating-stars">
                                    <% for (int i = 1; i <= 5; i++) { %>
                                        <span class="star <%= i <= feedback.getSatisfactionScore() ? "filled" : "" %>">&#9733;</span>
                                    <% } %>
                                </div>
                                <small class="text-muted">(<%= feedback.getSatisfactionScore() %>/5)</small>
                            </td>
                            <td>
                                <span class="badge badge-light">
                                    <i class="fas fa-calendar-alt"></i>
                                    <%= feedback.getCreatedTime() != null ? feedback.getCreatedTime() : "" %>
                                </span>
                            </td>
                            <td>
                                <div class="btn-action-group">
                                    <a href="${pageContext.request.contextPath}/feedback/view?id=<%= feedback.getId() %>" class="btn-action btn-action-view" title="查看">
                                        <i class="fas fa-eye"></i>
                                    </a>
                                    <a href="javascript:if(confirm('确定要删除这条反馈吗？')) location.href='${pageContext.request.contextPath}/feedback/deleteOwn?id=<%= feedback.getId() %>'" class="btn-action btn-action-delete" title="删除">
                                        <i class="fas fa-trash-alt"></i>
                                    </a>
                                </div>
                            </td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
                <% } %>
                
            </div>
        </div>
        
        <!-- 分页 -->
        <% if (!feedbacks.isEmpty()) { %>
        <nav aria-label="我的反馈列表分页" class="mt-4">
            <ul class="pagination pagination-custom justify-content-center">
                <li class="page-item <%= currentPage <= 1 ? "disabled" : "" %>">
                    <a class="page-link" href="${pageContext.request.contextPath}/feedback/my?page=1">
                        <i class="fas fa-angle-double-left"></i> 首页
                    </a>
                </li>
                <li class="page-item <%= currentPage <= 1 ? "disabled" : "" %>">
                    <a class="page-link" href="${pageContext.request.contextPath}/feedback/my?page=<%= currentPage - 1 %>">
                        <i class="fas fa-angle-left"></i> 上一页
                    </a>
                </li>
                
                <% 
                    int startPage = Math.max(1, currentPage - 2);
                    int endPage = Math.min(totalPages, currentPage + 2);
                %>
                
                <% for (int i = startPage; i <= endPage; i++) { %>
                <li class="page-item <%= i == currentPage ? "active" : "" %>">
                    <a class="page-link" href="${pageContext.request.contextPath}/feedback/my?page=<%= i %>"><%= i %></a>
                </li>
                <% } %>
                
                <li class="page-item <%= currentPage >= totalPages ? "disabled" : "" %>">
                    <a class="page-link" href="${pageContext.request.contextPath}/feedback/my?page=<%= currentPage + 1 %>">
                        下一页 <i class="fas fa-angle-right"></i>
                    </a>
                </li>
                <li class="page-item <%= currentPage >= totalPages ? "disabled" : "" %>">
                    <a class="page-link" href="${pageContext.request.contextPath}/feedback/my?page=<%= totalPages %>">
                        末页 <i class="fas fa-angle-double-right"></i>
                    </a>
                </li>
            </ul>
        </nav>
        <% } %>
    </div>
    
    <%@ include file="../footer.jsp" %>
</body>
</html>