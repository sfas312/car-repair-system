<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.carrepair.entity.User" %>
<%@ page import="com.carrepair.entity.RepairOrder" %>
<%@ page import="java.util.List" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || (!"admin".equals(user.getRole()) && !"mechanic".equals(user.getRole()))) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
    
    List<RepairOrder> repairOrders = (List<RepairOrder>) request.getAttribute("repairOrders");
    Integer currentPage = (Integer) request.getAttribute("currentPage");
    Integer totalPages = (Integer) request.getAttribute("totalPages");
    Integer totalCount = (Integer) request.getAttribute("totalCount");
    
    if (repairOrders == null) repairOrders = new java.util.ArrayList<>();
    if (currentPage == null) currentPage = 1;
    if (totalPages == null) totalPages = 1;
    if (totalCount == null) totalCount = 0;
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>维修订单管理 - 汽车维修管理系统</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
</head>
<body>
    <%@ include file="../header.jsp" %>
    
    <div class="container page-container">
        <div class="page-header d-flex justify-content-between align-items-center">
            <div>
                <h2 class="page-title"><i class="fas fa-clipboard-list"></i> 维修订单管理</h2>
                <p class="page-subtitle">管理所有维修订单信息</p>
            </div>
            <a href="${pageContext.request.contextPath}/repairOrder/add" class="btn btn-custom btn-primary-custom">
                <i class="fas fa-plus"></i> 添加订单
            </a>
        </div>
        
        <div class="card card-custom animate-fade-in">
            <div class="card-header d-flex justify-content-between align-items-center">
                <span><i class="fas fa-list"></i> 订单列表</span>
                <span class="badge badge-light">共 <%= totalCount %> 条记录</span>
            </div>
            <div class="card-body p-0">
                <div class="table-responsive">
                    <table class="table table-custom mb-0">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>订单编号</th>
                                <th>车牌号</th>
                                <th>维修金额</th>
                                <th>维修时间</th>
                                <th>创建时间</th>
                                <th>操作</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% if (repairOrders.isEmpty()) { %>
                            <tr>
                                <td colspan="7" class="text-center py-5">
                                    <div class="empty-state">
                                        <i class="fas fa-inbox"></i>
                                        <h5>暂无订单数据</h5>
                                        <p>点击上方按钮添加新订单</p>
                                    </div>
                                </td>
                            </tr>
                            <% } %>
                            <% for (RepairOrder order : repairOrders) { %>
                            <tr>
                                <td><%= order.getId() %></td>
                                <td><strong><%= order.getOrderId() %></strong></td>
                                <td><span class="badge badge-dark"><i class="fas fa-car"></i> <%= order.getLicensePlate() %></span></td>
                                <td><span class="text-success font-weight-bold">¥<%= String.format("%.2f", order.getTotalAmount()) %></span></td>
                                <td><%= order.getRepairTime() != null ? order.getRepairTime() : "-" %></td>
                                <td><%= order.getCreatedTime() != null ? order.getCreatedTime() : "-" %></td>
                                <td>
                                    <div class="btn-action-group">
                                        <a href="${pageContext.request.contextPath}/repairOrder/view?id=<%= order.getId() %>" class="btn-action view" title="查看"><i class="fas fa-eye"></i></a>
                                        <a href="${pageContext.request.contextPath}/repairOrder/edit?id=<%= order.getId() %>" class="btn-action edit" title="编辑"><i class="fas fa-edit"></i></a>
                                        <a href="javascript:if(confirm('确定要删除吗？')) location.href='${pageContext.request.contextPath}/repairOrder/delete?id=<%= order.getId() %>'" class="btn-action delete" title="删除"><i class="fas fa-trash"></i></a>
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
        <nav aria-label="维修订单列表分页" class="mt-4">
            <ul class="pagination justify-content-center">
                        <li class="page-item <%= currentPage <= 1 ? "disabled" : "" %>">
                            <a class="page-link" href="${pageContext.request.contextPath}/repairOrder/list?page=1">首页</a>
                        </li>
                        <li class="page-item <%= currentPage <= 1 ? "disabled" : "" %>">
                            <a class="page-link" href="${pageContext.request.contextPath}/repairOrder/list?page=<%= currentPage - 1 %>">上一页</a>
                        </li>
                        
                        <% 
                            int startPage = Math.max(1, currentPage - 2);
                            int endPage = Math.min(totalPages, currentPage + 2);
                        %>
                        
                        <% for (int i = startPage; i <= endPage; i++) { %>
                        <li class="page-item <%= i == currentPage ? "active" : "" %>">
                            <a class="page-link" href="${pageContext.request.contextPath}/repairOrder/list?page=<%= i %>"><%= i %></a>
                        </li>
                        <% } %>
                        
                        <li class="page-item <%= currentPage >= totalPages ? "disabled" : "" %>">
                            <a class="page-link" href="${pageContext.request.contextPath}/repairOrder/list?page=<%= currentPage + 1 %>">下一页</a>
                        </li>
                        <li class="page-item <%= currentPage >= totalPages ? "disabled" : "" %>">
                            <a class="page-link" href="${pageContext.request.contextPath}/repairOrder/list?page=<%= totalPages %>">末页</a>
                        </li>
            </ul>
        </nav>
    </div>
    
    <%@ include file="../footer.jsp" %>
</body>
</html>