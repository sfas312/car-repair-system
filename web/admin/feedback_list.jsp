<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.carrepair.entity.User" %>
<%@ page import="com.carrepair.entity.CustomerFeedback" %>
<%@ page import="java.util.List" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || !"admin".equals(user.getRole())) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
    
    List<CustomerFeedback> feedbacks = (List<CustomerFeedback>) request.getAttribute("feedbacks");
    Integer currentPage = (Integer) request.getAttribute("currentPage");
    Integer totalPages = (Integer) request.getAttribute("totalPages");
    Integer totalCount = (Integer) request.getAttribute("totalCount");
    Double avgSatisfaction = (Double) request.getAttribute("avgSatisfaction");
    
    if (feedbacks == null) feedbacks = new java.util.ArrayList<>();
    if (currentPage == null) currentPage = 1;
    if (totalPages == null) totalPages = 1;
    if (totalCount == null) totalCount = 0;
    if (avgSatisfaction == null) avgSatisfaction = 0.0;
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>客户反馈管理 - 汽车维修管理系统</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
</head>
<body>
    <%@ include file="../header.jsp" %>
    
    <div class="container page-container">
        <div class="page-header">
            <h2 class="page-title"><i class="fas fa-comments"></i> 客户反馈管理</h2>
            <p class="page-subtitle">查看和管理所有客户反馈信息</p>
        </div>
        
        <!-- 满意度统计卡片 -->
        <div class="row mb-4">
            <div class="col-md-4">
                <div class="stat-card info">
                    <div class="stat-icon"><i class="fas fa-star"></i></div>
                    <div class="stat-number"><%= String.format("%.1f", avgSatisfaction) %></div>
                    <div class="stat-label">平均满意度</div>
                    <div class="rating-stars mt-2">
                        <% for (int i = 1; i <= 5; i++) { %>
                            <span class="star <%= i <= avgSatisfaction.intValue() ? "filled" : "" %>">&#9733;</span>
                        <% } %>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="stat-card primary">
                    <div class="stat-icon"><i class="fas fa-comment-dots"></i></div>
                    <div class="stat-number"><%= totalCount %></div>
                    <div class="stat-label">反馈总数</div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="stat-card success">
                    <div class="stat-icon"><i class="fas fa-smile"></i></div>
                    <div class="stat-number">优秀</div>
                    <div class="stat-label">服务评价</div>
                </div>
            </div>
        </div>
        
        <div class="card card-custom animate-fade-in">
            <div class="card-header d-flex justify-content-between align-items-center">
                <span><i class="fas fa-list"></i> 反馈列表</span>
                <span class="badge badge-light">共 <%= totalCount %> 条记录</span>
            </div>
            <div class="card-body p-0">
                <div class="table-responsive">
                    <table class="table table-custom mb-0">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>客户ID</th>
                                <th>留言</th>
                                <th>满意度</th>
                                <th>创建时间</th>
                                <th>操作</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% if (feedbacks.isEmpty()) { %>
                            <tr>
                                <td colspan="6" class="text-center py-5">
                                    <div class="empty-state">
                                        <i class="fas fa-inbox"></i>
                                        <h5>暂无反馈数据</h5>
                                        <p>客户还未提交任何反馈</p>
                                    </div>
                                </td>
                            </tr>
                            <% } %>
                            <% for (CustomerFeedback feedback : feedbacks) { %>
                            <tr>
                                <td><%= feedback.getId() %></td>
                                <td><span class="badge badge-secondary"><i class="fas fa-user"></i> <%= feedback.getCustomerId() %></span></td>
                                <td><%= feedback.getMessage() != null ? feedback.getMessage() : "-" %></td>
                                <td>
                                    <div class="rating-stars">
                                        <% for (int i = 1; i <= 5; i++) { %>
                                            <span class="star <%= i <= feedback.getSatisfactionScore() ? "filled" : "" %>">&#9733;</span>
                                        <% } %>
                                    </div>
                                    <small class="text-muted">(<%= feedback.getSatisfactionScore() %>/5)</small>
                                </td>
                                <td><%= feedback.getCreatedTime() != null ? feedback.getCreatedTime() : "-" %></td>
                                <td>
                                    <div class="btn-action-group">
                                        <a href="${pageContext.request.contextPath}/feedback/view?id=<%= feedback.getId() %>" class="btn-action view" title="查看"><i class="fas fa-eye"></i></a>
                                        <a href="${pageContext.request.contextPath}/feedback/edit?id=<%= feedback.getId() %>" class="btn-action edit" title="编辑"><i class="fas fa-edit"></i></a>
                                        <a href="javascript:if(confirm('确定要删除吗？')) location.href='${pageContext.request.contextPath}/feedback/delete?id=<%= feedback.getId() %>'" class="btn-action delete" title="删除"><i class="fas fa-trash"></i></a>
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
        <nav aria-label="客户反馈列表分页" class="mt-4">
            <ul class="pagination justify-content-center">
                        <li class="page-item <%= currentPage <= 1 ? "disabled" : "" %>">
                            <a class="page-link" href="${pageContext.request.contextPath}/feedback/list?page=1">首页</a>
                        </li>
                        <li class="page-item <%= currentPage <= 1 ? "disabled" : "" %>">
                            <a class="page-link" href="${pageContext.request.contextPath}/feedback/list?page=<%= currentPage - 1 %>">上一页</a>
                        </li>
                        
                        <% 
                            int startPage = Math.max(1, currentPage - 2);
                            int endPage = Math.min(totalPages, currentPage + 2);
                        %>
                        
                        <% for (int i = startPage; i <= endPage; i++) { %>
                        <li class="page-item <%= i == currentPage ? "active" : "" %>">
                            <a class="page-link" href="${pageContext.request.contextPath}/feedback/list?page=<%= i %>"><%= i %></a>
                        </li>
                        <% } %>
                        
                        <li class="page-item <%= currentPage >= totalPages ? "disabled" : "" %>">
                            <a class="page-link" href="${pageContext.request.contextPath}/feedback/list?page=<%= currentPage + 1 %>">下一页</a>
                        </li>
                        <li class="page-item <%= currentPage >= totalPages ? "disabled" : "" %>">
                            <a class="page-link" href="${pageContext.request.contextPath}/feedback/list?page=<%= totalPages %>">末页</a>
                        </li>
            </ul>
        </nav>
    </div>
    
    <%@ include file="../footer.jsp" %>
</body>
</html>