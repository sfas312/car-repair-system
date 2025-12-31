<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.carrepair.entity.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || !"admin".equals(user.getRole())) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
    // 获取当前时间问候
    java.util.Calendar cal = java.util.Calendar.getInstance();
    int hour = cal.get(java.util.Calendar.HOUR_OF_DAY);
    String greeting = "";
    String greetingIcon = "";
    if (hour >= 6 && hour < 12) {
        greeting = "早上好";
        greetingIcon = "fa-sun";
    } else if (hour >= 12 && hour < 18) {
        greeting = "下午好";
        greetingIcon = "fa-cloud-sun";
    } else {
        greeting = "晚上好";
        greetingIcon = "fa-moon";
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>管理员首页 - 汽车维修管理系统</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        body {
            background: url('${pageContext.request.contextPath}/images/cncn.png') no-repeat center center fixed;
            background-size: cover;
            position: relative;
        }
        
        body::before {
            content: '';
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(255, 255, 255, 0.92);
            z-index: -1;
        }
        
        .welcome-banner {
            background: linear-gradient(135deg, #fff 0%, #f8f9fa 100%);
            border-radius: 12px;
            padding: 40px 50px;
            margin-bottom: 35px;
            position: relative;
            overflow: hidden;
            box-shadow: 0 2px 15px rgba(0, 0, 0, 0.08);
            border-left: 4px solid #c62828;
        }
        
        .welcome-banner::before {
            content: '';
            position: absolute;
            top: -50px;
            right: -50px;
            width: 200px;
            height: 200px;
            background: radial-gradient(circle, rgba(198, 40, 40, 0.05) 0%, transparent 70%);
            border-radius: 50%;
        }
        
        .welcome-banner .greeting-icon {
            font-size: 2.5rem;
            margin-bottom: 10px;
            display: inline-block;
            color: #c62828;
        }
        
        .welcome-banner h2 {
            font-size: 2rem;
            font-weight: 700;
            margin-bottom: 8px;
            color: #333;
            position: relative;
        }
        
        .welcome-banner p {
            font-size: 1rem;
            color: #666;
            margin: 0;
            position: relative;
        }
        
        .welcome-banner .datetime {
            position: absolute;
            right: 50px;
            top: 50%;
            transform: translateY(-50%);
            text-align: right;
        }
        
        .welcome-banner .datetime .date {
            font-size: 0.95rem;
            color: #666;
            margin-bottom: 5px;
        }
        
        .welcome-banner .datetime .time {
            font-size: 2rem;
            font-weight: 700;
            color: #c62828;
        }
        
        .section-title {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 25px;
            padding-bottom: 12px;
            border-bottom: 2px solid #f0f0f0;
        }
        
        .section-title h4 {
            margin: 0;
            font-weight: 700;
            color: #333;
            font-size: 1.3rem;
        }
        
        .section-title i {
            width: 36px;
            height: 36px;
            background: linear-gradient(135deg, #c62828 0%, #8e0000 100%);
            border-radius: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #fff;
            font-size: 1rem;
        }
        
        .module-card {
            background: #fff;
            border-radius: 12px;
            padding: 30px 25px;
            text-align: center;
            box-shadow: 0 2px 12px rgba(0, 0, 0, 0.06);
            transition: all 0.3s ease;
            height: 100%;
            position: relative;
            overflow: hidden;
            border: 1px solid #f0f0f0;
        }
        
        .module-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 3px;
            background: linear-gradient(90deg, #c62828, #e57373);
            transform: scaleX(0);
            transition: transform 0.3s ease;
        }
        
        .module-card:hover::before {
            transform: scaleX(1);
        }
        
        .module-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.12);
            border-color: #c62828;
        }
        
        .module-card .icon-wrapper {
            width: 70px;
            height: 70px;
            border-radius: 14px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 20px;
            color: #fff;
            font-size: 1.8rem;
            transition: transform 0.3s ease;
        }
        
        .module-card:hover .icon-wrapper {
            transform: scale(1.05);
        }
        
        .module-card h5 {
            font-weight: 700;
            margin-bottom: 10px;
            color: #333;
            font-size: 1.1rem;
        }
        
        .module-card p {
            color: #888;
            font-size: 0.9rem;
            margin-bottom: 20px;
            line-height: 1.5;
        }
        
        .module-card .btn {
            border-radius: 25px;
            padding: 10px 25px;
            font-weight: 600;
            transition: all 0.3s ease;
        }
        
        .quick-access {
            background: #fff;
            border-radius: 12px;
            padding: 25px;
            margin-top: 30px;
            box-shadow: 0 2px 12px rgba(0, 0, 0, 0.06);
            border: 1px solid #f0f0f0;
        }
        
        .quick-access h5 {
            color: #333;
            font-weight: 700;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 10px;
            font-size: 1.2rem;
        }
        
        .quick-access h5 i {
            color: #c62828;
            font-size: 1.3rem;
        }
        
        .quick-link {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 10px 12px;
            background: #f8f9fa;
            border-radius: 8px;
            color: #333;
            text-decoration: none;
            transition: all 0.2s ease;
            margin-bottom: 8px;
            border: 1px solid #e9ecef;
        }
        
        .quick-link:hover {
            background: #fff5f5;
            color: #c62828;
            text-decoration: none;
            border-color: #c62828;
            transform: translateX(3px);
        }
        
        .quick-link i {
            width: 32px;
            height: 32px;
            background: linear-gradient(135deg, #c62828 0%, #8e0000 100%);
            border-radius: 6px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #fff;
            font-size: 0.9rem;
        }
        
        @media (max-width: 768px) {
            .welcome-banner {
                padding: 30px;
            }
            
            .welcome-banner .datetime {
                position: static;
                transform: none;
                text-align: left;
                margin-top: 15px;
            }
            
            .welcome-banner h2 {
                font-size: 1.6rem;
            }
        }
    </style>
</head>
<body>
    <%@ include file="../header.jsp" %>
    
    <div class="container page-container">
        <!-- 欢迎横幅 -->
        <div class="welcome-banner animate-fade-in">
            <div style="position: relative; z-index: 1;">
                <i class="fas <%= greetingIcon %> greeting-icon"></i>
                <h2><%= greeting %>，<%= user.getUsername() %>！</h2>
                <p>欢迎回到汽车维修管理系统控制台，您可以在这里管理整个系统</p>
            </div>
            <div class="datetime" style="z-index: 1;">
                <div class="date" id="currentDate"></div>
                <div class="time" id="currentTime"></div>
            </div>
        </div>
        
        <!-- 管理模块 -->
        <div class="section-title">
            <i class="fas fa-th-large"></i>
            <h4>管理模块</h4>
        </div>
        
        <div class="row">
            <div class="col-lg-3 col-md-6 mb-4">
                <div class="module-card animate-fade-in">
                    <div class="icon-wrapper" style="background: linear-gradient(135deg, #c62828 0%, #8e0000 100%);">
                        <i class="fas fa-users"></i>
                    </div>
                    <h5>客户管理</h5>
                    <p>管理客户信息、查看客户详情、客户数据分析</p>
                    <a href="${pageContext.request.contextPath}/customer/list" class="btn btn-custom btn-primary-custom">
                        <i class="fas fa-arrow-right"></i> 进入管理
                    </a>
                </div>
            </div>
            <div class="col-lg-3 col-md-6 mb-4">
                <div class="module-card animate-fade-in" style="animation-delay: 0.1s">
                    <div class="icon-wrapper" style="background: linear-gradient(135deg, #2e7d32 0%, #1b5e20 100%);">
                        <i class="fas fa-car"></i>
                    </div>
                    <h5>车辆管理</h5>
                    <p>管理车辆信息、追踪车辆状态、维修历史</p>
                    <a href="${pageContext.request.contextPath}/vehicle/list" class="btn btn-custom btn-success-custom">
                        <i class="fas fa-arrow-right"></i> 进入管理
                    </a>
                </div>
            </div>
            <div class="col-lg-3 col-md-6 mb-4">
                <div class="module-card animate-fade-in" style="animation-delay: 0.2s">
                    <div class="icon-wrapper" style="background: linear-gradient(135deg, #0288d1 0%, #01579b 100%);">
                        <i class="fas fa-user-cog"></i>
                    </div>
                    <h5>维修人员</h5>
                    <p>管理维修人员信息、排班安排、工作记录</p>
                    <a href="${pageContext.request.contextPath}/mechanic/list" class="btn btn-custom btn-info-custom">
                        <i class="fas fa-arrow-right"></i> 进入管理
                    </a>
                </div>
            </div>
            <div class="col-lg-3 col-md-6 mb-4">
                <div class="module-card animate-fade-in" style="animation-delay: 0.3s">
                    <div class="icon-wrapper" style="background: linear-gradient(135deg, #f57c00 0%, #e65100 100%);">
                        <i class="fas fa-tools"></i>
                    </div>
                    <h5>维修记录</h5>
                    <p>查看和管理所有维修记录、维修进度追踪</p>
                    <a href="${pageContext.request.contextPath}/repair/list" class="btn btn-custom btn-warning-custom">
                        <i class="fas fa-arrow-right"></i> 进入管理
                    </a>
                </div>
            </div>
        </div>
        
        <div class="row">
            <div class="col-lg-3 col-md-6 mb-4">
                <div class="module-card animate-fade-in" style="animation-delay: 0.4s">
                    <div class="icon-wrapper" style="background: linear-gradient(135deg, #d32f2f 0%, #b71c1c 100%);">
                        <i class="fas fa-clipboard-list"></i>
                    </div>
                    <h5>维修订单</h5>
                    <p>管理维修订单、费用结算、订单状态查询</p>
                    <a href="${pageContext.request.contextPath}/repairOrder/list" class="btn btn-custom btn-danger-custom">
                        <i class="fas fa-arrow-right"></i> 进入管理
                    </a>
                </div>
            </div>
            <div class="col-lg-3 col-md-6 mb-4">
                <div class="module-card animate-fade-in" style="animation-delay: 0.5s">
                    <div class="icon-wrapper" style="background: linear-gradient(135deg, #1a237e 0%, #0d47a1 100%);">
                        <i class="fas fa-cogs"></i>
                    </div>
                    <h5>零件库存</h5>
                    <p>管理零件库存、采购记录、库存预警</p>
                    <a href="${pageContext.request.contextPath}/parts/list" class="btn btn-custom" style="background: linear-gradient(135deg, #1a237e 0%, #0d47a1 100%); color: #fff;">
                        <i class="fas fa-arrow-right"></i> 进入管理
                    </a>
                </div>
            </div>
            <div class="col-lg-3 col-md-6 mb-4">
                <div class="module-card animate-fade-in" style="animation-delay: 0.6s">
                    <div class="icon-wrapper" style="background: linear-gradient(135deg, #00695c 0%, #004d40 100%);">
                        <i class="fas fa-comments"></i>
                    </div>
                    <h5>客户反馈</h5>
                    <p>查看和处理客户反馈信息、满意度分析</p>
                    <a href="${pageContext.request.contextPath}/feedback/list" class="btn btn-custom" style="background: linear-gradient(135deg, #00695c 0%, #004d40 100%); color: #fff;">
                        <i class="fas fa-arrow-right"></i> 进入管理
                    </a>
                </div>
            </div>
            <div class="col-lg-3 col-md-6 mb-4">
                <div class="module-card animate-fade-in" style="animation-delay: 0.7s">
                    <div class="icon-wrapper" style="background: linear-gradient(135deg, #5e35b1 0%, #4527a0 100%);">
                        <i class="fas fa-tachometer-alt"></i>
                    </div>
                    <h5>系统仪表板</h5>
                    <p>查看系统统计、数据分析、年度报告</p>
                    <a href="${pageContext.request.contextPath}/admin/dashboard" class="btn btn-custom" style="background: linear-gradient(135deg, #5e35b1 0%, #4527a0 100%); color: #fff;">
                        <i class="fas fa-arrow-right"></i> 进入仪表板
                    </a>
                </div>
            </div>
        </div>
        
        <!-- 快捷操作 -->
        <div class="quick-access animate-fade-in" style="animation-delay: 0.8s">
            <h5><i class="fas fa-bolt"></i> 快捷操作</h5>
            <div class="row">
                <div class="col-md-2 col-sm-4 col-6">
                    <a href="${pageContext.request.contextPath}/customer/add" class="quick-link">
                        <i class="fas fa-user-plus"></i>
                        <span>添加客户</span>
                    </a>
                </div>
                <div class="col-md-2 col-sm-4 col-6">
                    <a href="${pageContext.request.contextPath}/vehicle/add" class="quick-link">
                        <i class="fas fa-car"></i>
                        <span>添加车辆</span>
                    </a>
                </div>
                <div class="col-md-2 col-sm-4 col-6">
                    <a href="${pageContext.request.contextPath}/mechanic/add" class="quick-link">
                        <i class="fas fa-user-cog"></i>
                        <span>添加维修员</span>
                    </a>
                </div>
                <div class="col-md-2 col-sm-4 col-6">
                    <a href="${pageContext.request.contextPath}/repair/add" class="quick-link">
                        <i class="fas fa-wrench"></i>
                        <span>添加维修</span>
                    </a>
                </div>
                <div class="col-md-2 col-sm-4 col-6">
                    <a href="${pageContext.request.contextPath}/repairOrder/add" class="quick-link">
                        <i class="fas fa-file-alt"></i>
                        <span>添加订单</span>
                    </a>
                </div>
                <div class="col-md-2 col-sm-4 col-6">
                    <a href="${pageContext.request.contextPath}/parts/add" class="quick-link">
                        <i class="fas fa-plus-circle"></i>
                        <span>添加零件</span>
                    </a>
                </div>
            </div>
        </div>
    </div>
    
    <%@ include file="../footer.jsp" %>
    
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // 实时时钟
        function updateDateTime() {
            const now = new Date();
            const options = { weekday: 'long', year: 'numeric', month: 'long', day: 'numeric' };
            document.getElementById('currentDate').textContent = now.toLocaleDateString('zh-CN', options);
            document.getElementById('currentTime').textContent = now.toLocaleTimeString('zh-CN', { hour: '2-digit', minute: '2-digit' });
        }
        
        updateDateTime();
        setInterval(updateDateTime, 1000);
    </script>
</body>
</html>
