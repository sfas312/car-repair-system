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
    
    <div class="container mt-5">
        <div class="row">
            <div class="col-md-12">
                <h2>客户反馈管理</h2>
                
                <div class="alert alert-info">
                    <strong>平均满意度评分:</strong> 
                    <% for (int i = 1; i <= 5; i++) { %>
                        <% if (i <= avgSatisfaction.intValue()) { %>
                            <span class="text-warning">&#9733;</span>
                        <% } else { %>
                            <span class="text-muted">&#9734;</span>
                        <% } %>
                    <% } %>
                    (<%= String.format("%.2f", avgSatisfaction) %>/5.00)
                </div>
                
                <div class="d-flex justify-content-between align-items-center mb-3">
                    <div>共 <%= totalCount %> 条记录</div>
                </div>
                
                <table class="table table-striped">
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
                        <% for (CustomerFeedback feedback : feedbacks) { %>
                        <tr>
                            <td><%= feedback.getId() %></td>
                            <td><%= feedback.getCustomerId() %></td>
                            <td><%= feedback.getMessage() %></td>
                            <td>
                                <% for (int i = 1; i <= 5; i++) { %>
                                    <% if (i <= feedback.getSatisfactionScore()) { %>
                                        <span class="text-warning">&#9733;</span>
                                    <% } else { %>
                                        <span class="text-muted">&#9734;</span>
                                    <% } %>
                                <% } %>
                                (<%= feedback.getSatisfactionScore() %>/5)
                            </td>
                            <td><%= feedback.getCreatedTime() != null ? feedback.getCreatedTime() : "" %></td>
                            <td>
                                <a href="${pageContext.request.contextPath}/feedback/view?id=<%= feedback.getId() %>" class="btn btn-info btn-sm">查看</a>
                                <a href="${pageContext.request.contextPath}/feedback/edit?id=<%= feedback.getId() %>" class="btn btn-primary btn-sm">编辑</a>
                                <a href="javascript:if(confirm('确定要删除吗？')) location.href='${pageContext.request.contextPath}/feedback/delete?id=<%= feedback.getId() %>'" class="btn btn-danger btn-sm">删除</a>
                            </td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
                
                <!-- 分页 -->
                <nav aria-label="客户反馈列表分页">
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
        </div>
    </div>
    
    <%@ include file="../footer.jsp" %>
</body>
</html>