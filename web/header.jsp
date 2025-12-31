<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.carrepair.entity.User" %>
<%
    String role = (String) session.getAttribute("role");
    User currentUser = (User) session.getAttribute("user");
    String username = currentUser != null ? currentUser.getUsername() : "用户";
    String initial = username.length() > 0 ? username.substring(0, 1).toUpperCase() : "U";
    
    // 获取角色显示名称
    String roleDisplayName = "用户";
    String roleIcon = "fa-user";
    if ("admin".equals(role)) {
        roleDisplayName = "管理员";
        roleIcon = "fa-user-shield";
    } else if ("mechanic".equals(role)) {
        roleDisplayName = "维修员";
        roleIcon = "fa-user-cog";
    } else if ("customer".equals(role)) {
        roleDisplayName = "客户";
        roleIcon = "fa-user";
    }
%>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
<style>
    .navbar-enhanced {
        background: linear-gradient(135deg, #1a1a2e 0%, #16213e 50%, #0f3460 100%) !important;
        box-shadow: 0 4px 20px rgba(0, 0, 0, 0.3);
        padding: 0.6rem 1rem;
        position: sticky;
        top: 0;
        z-index: 1030;
    }
    
    .navbar-enhanced .navbar-brand {
        font-size: 1.5rem;
        font-weight: 700;
        color: #fff !important;
        display: flex;
        align-items: center;
        gap: 12px;
        transition: all 0.3s ease;
    }
    
    .navbar-enhanced .navbar-brand:hover {
        transform: scale(1.02);
    }
    
    .navbar-enhanced .navbar-brand .brand-icon {
        width: 45px;
        height: 45px;
        background: linear-gradient(135deg, #c62828 0%, #8e0000 100%);
        border-radius: 12px;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 1.3rem;
        box-shadow: 0 4px 15px rgba(198, 40, 40, 0.4);
    }
    
    .navbar-enhanced .nav-link {
        color: rgba(255, 255, 255, 0.85) !important;
        font-weight: 500;
        padding: 0.6rem 1rem !important;
        margin: 0 3px;
        border-radius: 10px;
        transition: all 0.3s ease;
        display: flex;
        align-items: center;
        gap: 8px;
        position: relative;
    }
    
    .navbar-enhanced .nav-link:hover {
        color: #fff !important;
        background: rgba(255, 255, 255, 0.1);
        transform: translateY(-2px);
    }
    
    .navbar-enhanced .nav-link.active {
        color: #fff !important;
        background: linear-gradient(135deg, #c62828 0%, #8e0000 100%);
        box-shadow: 0 4px 15px rgba(198, 40, 40, 0.3);
    }
    
    .navbar-enhanced .nav-link i {
        font-size: 1rem;
    }
    
    .user-dropdown {
        position: relative;
    }
    
    .user-dropdown .dropdown-toggle {
        display: flex;
        align-items: center;
        gap: 12px;
        padding: 8px 15px;
        background: rgba(255, 255, 255, 0.1);
        border-radius: 30px;
        color: #fff !important;
        transition: all 0.3s ease;
        border: none;
    }
    
    .user-dropdown .dropdown-toggle:hover {
        background: rgba(255, 255, 255, 0.15);
    }
    
    .user-dropdown .dropdown-toggle::after {
        margin-left: 5px;
        border-top-color: #fff;
    }
    
    .user-dropdown .user-avatar {
        width: 38px;
        height: 38px;
        background: linear-gradient(135deg, #c62828 0%, #8e0000 100%);
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        font-weight: 700;
        font-size: 1rem;
        box-shadow: 0 2px 10px rgba(198, 40, 40, 0.4);
    }
    
    .user-dropdown .user-info {
        text-align: left;
        line-height: 1.2;
    }
    
    .user-dropdown .user-info .name {
        font-weight: 600;
        font-size: 0.95rem;
    }
    
    .user-dropdown .user-info .role {
        font-size: 0.75rem;
        opacity: 0.8;
    }
    
    .user-dropdown .dropdown-menu {
        background: #fff;
        border: none;
        border-radius: 15px;
        box-shadow: 0 10px 40px rgba(0, 0, 0, 0.2);
        padding: 10px;
        min-width: 220px;
        margin-top: 10px;
        animation: dropdownFade 0.2s ease;
    }
    
    @keyframes dropdownFade {
        from {
            opacity: 0;
            transform: translateY(-10px);
        }
        to {
            opacity: 1;
            transform: translateY(0);
        }
    }
    
    .user-dropdown .dropdown-item {
        display: flex;
        align-items: center;
        gap: 12px;
        padding: 12px 15px;
        border-radius: 10px;
        color: #333;
        transition: all 0.2s ease;
    }
    
    .user-dropdown .dropdown-item:hover {
        background: #f5f5f5;
        color: #c62828;
    }
    
    .user-dropdown .dropdown-item i {
        width: 20px;
        text-align: center;
        color: #666;
    }
    
    .user-dropdown .dropdown-item:hover i {
        color: #c62828;
    }
    
    .user-dropdown .dropdown-divider {
        margin: 8px 0;
        border-color: #eee;
    }
    
    .user-dropdown .dropdown-item.logout {
        color: #c62828;
    }
    
    .user-dropdown .dropdown-item.logout i {
        color: #c62828;
    }
    
    .nav-badge {
        position: absolute;
        top: 5px;
        right: 5px;
        width: 8px;
        height: 8px;
        background: #4caf50;
        border-radius: 50%;
        border: 2px solid #16213e;
    }
    
    @media (max-width: 991px) {
        .navbar-enhanced .navbar-collapse {
            background: rgba(0, 0, 0, 0.3);
            border-radius: 15px;
            padding: 15px;
            margin-top: 15px;
        }
        
        .navbar-enhanced .nav-link {
            padding: 12px 15px !important;
            margin: 3px 0;
        }
        
        .user-dropdown .dropdown-toggle {
            width: 100%;
            justify-content: center;
        }
    }
</style>

<nav class="navbar navbar-expand-lg navbar-dark navbar-enhanced">
    <div class="container">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/">
            <span class="brand-icon"><i class="fas fa-car-alt"></i></span>
            <span>汽车维修管理</span>
        </a>
        <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarNav" 
                aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav mr-auto">
                <% if ("admin".equals(role)) { %>
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/admin/">
                            <i class="fas fa-home"></i> <span>首页</span>
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/admin/dashboard">
                            <i class="fas fa-tachometer-alt"></i> <span>仪表板</span>
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/customer/list">
                            <i class="fas fa-users"></i> <span>客户</span>
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/vehicle/list">
                            <i class="fas fa-car"></i> <span>车辆</span>
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/mechanic/list">
                            <i class="fas fa-user-cog"></i> <span>维修员</span>
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/repair/list">
                            <i class="fas fa-tools"></i> <span>维修</span>
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/repairOrder/list">
                            <i class="fas fa-clipboard-list"></i> <span>订单</span>
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/parts/list">
                            <i class="fas fa-cogs"></i> <span>零件</span>
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/feedback/list">
                            <i class="fas fa-comments"></i> <span>反馈</span>
                        </a>
                    </li>
                <% } else if ("mechanic".equals(role)) { %>
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/mechanic/dashboard">
                            <i class="fas fa-tachometer-alt"></i> <span>仪表板</span>
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/vehicle/list">
                            <i class="fas fa-car"></i> <span>车辆</span>
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/repair/list">
                            <i class="fas fa-tools"></i> <span>维修记录</span>
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/repairOrder/list">
                            <i class="fas fa-clipboard-list"></i> <span>订单</span>
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/parts/list">
                            <i class="fas fa-cogs"></i> <span>零件</span>
                        </a>
                    </li>
                <% } else if ("customer".equals(role)) { %>
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/customer/dashboard">
                            <i class="fas fa-tachometer-alt"></i> <span>仪表板</span>
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/customer/viewOwn">
                            <i class="fas fa-user"></i> <span>个人信息</span>
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/vehicle/list">
                            <i class="fas fa-car"></i> <span>我的车辆</span>
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/feedback/my">
                            <i class="fas fa-comments"></i> <span>我的反馈</span>
                        </a>
                    </li>
                <% } %>
            </ul>
            <ul class="navbar-nav align-items-center">
                <li class="nav-item dropdown user-dropdown">
                    <a class="nav-link dropdown-toggle" href="#" id="userDropdown" role="button" 
                       data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
                        <div class="user-avatar"><%= initial %></div>
                        <div class="user-info">
                            <div class="name"><%= username %></div>
                            <div class="role"><i class="fas <%= roleIcon %>"></i> <%= roleDisplayName %></div>
                        </div>
                    </a>
                    <div class="dropdown-menu dropdown-menu-right" aria-labelledby="userDropdown">
                        <div class="dropdown-item" style="pointer-events: none; opacity: 0.7;">
                            <i class="fas fa-user-circle"></i>
                            <div>
                                <div style="font-weight: 600;"><%= username %></div>
                                <small style="color: #888;"><%= roleDisplayName %></small>
                            </div>
                        </div>
                        <div class="dropdown-divider"></div>
                        <% if ("admin".equals(role)) { %>
                        <a class="dropdown-item" href="${pageContext.request.contextPath}/admin/dashboard">
                            <i class="fas fa-tachometer-alt"></i> 系统仪表板
                        </a>
                        <% } else if ("customer".equals(role)) { %>
                        <a class="dropdown-item" href="${pageContext.request.contextPath}/customer/viewOwn">
                            <i class="fas fa-user-edit"></i> 编辑个人信息
                        </a>
                        <% } %>
                        <div class="dropdown-divider"></div>
                        <a class="dropdown-item logout" href="${pageContext.request.contextPath}/logout">
                            <i class="fas fa-sign-out-alt"></i> 退出登录
                        </a>
                    </div>
                </li>
            </ul>
        </div>
    </div>
</nav>