<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.carrepair.entity.User" %>
<%@ page import="com.carrepair.entity.Customer" %>
<%@ page import="java.util.List" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || !"admin".equals(user.getRole())) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
    
    List<Customer> customers = (List<Customer>) request.getAttribute("customers");
    Integer currentPage = (Integer) request.getAttribute("currentPage");
    Integer totalPages = (Integer) request.getAttribute("totalPages");
    Integer totalCount = (Integer) request.getAttribute("totalCount");
    
    if (customers == null) customers = new java.util.ArrayList<>();
    if (currentPage == null) currentPage = 1;
    if (totalPages == null) totalPages = 1;
    if (totalCount == null) totalCount = 0;
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>客户管理 - 汽车维修管理系统</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <%@ include file="../header.jsp" %>
    
    <div class="container page-container">
        <div class="page-header">
            <div class="d-flex justify-content-between align-items-center flex-wrap">
                <div>
                    <h2 class="page-title">
                        <i class="fas fa-users"></i> 客户管理
                    </h2>
                    <p class="page-subtitle">共 <strong><%= totalCount %></strong> 条记录</p>
                </div>
                <a href="${pageContext.request.contextPath}/customer/add" class="btn btn-custom btn-primary-custom">
                    <i class="fas fa-plus"></i> 添加客户
                </a>
            </div>
        </div>
        
        <div class="card-custom animate-fade-in">
            <div class="table-responsive">
                <table class="table table-custom mb-0">
                    <thead>
                        <tr>
                            <th><i class="fas fa-hashtag"></i> ID</th>
                            <th><i class="fas fa-user"></i> 姓名</th>
                            <th><i class="fas fa-venus-mars"></i> 性别</th>
                            <th><i class="fas fa-id-card"></i> 身份证号</th>
                            <th><i class="fas fa-phone"></i> 联系方式</th>
                            <th><i class="fas fa-envelope"></i> 邮箱</th>
                            <th><i class="fas fa-clock"></i> 创建时间</th>
                            <th><i class="fas fa-cog"></i> 操作</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% if (customers.isEmpty()) { %>
                        <tr>
                            <td colspan="8">
                                <div class="empty-state">
                                    <i class="fas fa-inbox"></i>
                                    <h5>暂无数据</h5>
                                    <p>还没有客户信息，点击上方按钮添加</p>
                                </div>
                            </td>
                        </tr>
                        <% } else { %>
                        <% for (Customer customer : customers) { %>
                        <tr>
                            <td><span class="badge badge-secondary"><%= customer.getId() %></span></td>
                            <td><strong><%= customer.getName() %></strong></td>
                            <td>
                                <% if ("男".equals(customer.getGender())) { %>
                                    <span class="badge badge-primary"><i class="fas fa-mars"></i> 男</span>
                                <% } else { %>
                                    <span class="badge badge-danger"><i class="fas fa-venus"></i> 女</span>
                                <% } %>
                            </td>
                            <td><%= customer.getIdCard() %></td>
                            <td><i class="fas fa-phone text-success"></i> <%= customer.getPhone() %></td>
                            <td><%= customer.getEmail() != null ? customer.getEmail() : "-" %></td>
                            <td><%= customer.getCreatedTime() != null ? customer.getCreatedTime() : "-" %></td>
                            <td>
                                <div class="btn-action-group">
                                    <a href="${pageContext.request.contextPath}/customer/view?id=<%= customer.getId() %>" 
                                       class="btn btn-action view" title="查看">
                                        <i class="fas fa-eye"></i>
                                    </a>
                                    <a href="${pageContext.request.contextPath}/customer/edit?id=<%= customer.getId() %>" 
                                       class="btn btn-action edit" title="编辑">
                                        <i class="fas fa-edit"></i>
                                    </a>
                                    <a href="javascript:if(confirm('确定要删除该客户吗？')) location.href='${pageContext.request.contextPath}/customer/delete?id=<%= customer.getId() %>'" 
                                       class="btn btn-action delete" title="删除">
                                        <i class="fas fa-trash"></i>
                                    </a>
                                </div>
                            </td>
                        </tr>
                        <% } %>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>
        
        <!-- 分页 -->
        <% if (totalPages > 1) { %>
        <nav aria-label="客户列表分页" class="mt-4">
            <ul class="pagination justify-content-center">
                <li class="page-item <%= currentPage <= 1 ? "disabled" : "" %>">
                    <a class="page-link" href="${pageContext.request.contextPath}/customer/list?page=1">
                        <i class="fas fa-angle-double-left"></i>
                    </a>
                </li>
                <li class="page-item <%= currentPage <= 1 ? "disabled" : "" %>">
                    <a class="page-link" href="${pageContext.request.contextPath}/customer/list?page=<%= currentPage - 1 %>">
                        <i class="fas fa-angle-left"></i>
                    </a>
                </li>
                
                <% 
                    int startPage = Math.max(1, currentPage - 2);
                    int endPage = Math.min(totalPages, currentPage + 2);
                %>
                
                <% for (int i = startPage; i <= endPage; i++) { %>
                <li class="page-item <%= i == currentPage ? "active" : "" %>">
                    <a class="page-link" href="${pageContext.request.contextPath}/customer/list?page=<%= i %>"><%= i %></a>
                </li>
                <% } %>
                
                <li class="page-item <%= currentPage >= totalPages ? "disabled" : "" %>">
                    <a class="page-link" href="${pageContext.request.contextPath}/customer/list?page=<%= currentPage + 1 %>">
                        <i class="fas fa-angle-right"></i>
                    </a>
                </li>
                <li class="page-item <%= currentPage >= totalPages ? "disabled" : "" %>">
                    <a class="page-link" href="${pageContext.request.contextPath}/customer/list?page=<%= totalPages %>">
                        <i class="fas fa-angle-double-right"></i>
                    </a>
                </li>
            </ul>
        </nav>
        <% } %>
    </div>
    
    <%@ include file="../footer.jsp" %>
    
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>