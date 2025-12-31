<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String basePath = request.getScheme() + "://" + request.getServerName() + ":" + request.getServerPort() + request.getContextPath();
    // 添加版本号防止缓存
    String version = "v=" + System.currentTimeMillis();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta http-equiv="Cache-Control" content="no-cache, no-store, must-revalidate">
    <meta http-equiv="Pragma" content="no-cache">
    <meta http-equiv="Expires" content="0">
    <title>登录 - 汽车维修管理系统</title>
    <base href="<%=basePath%>/">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: 'Segoe UI', 'Microsoft YaHei', sans-serif;
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
        }
        
        .login-container {
            width: 100%;
            max-width: 450px;
            padding: 20px;
            z-index: 10;
        }
        
        .login-card {
            background: #fff;
            border-radius: 16px;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.1);
            overflow: hidden;
        }
        
        .login-header {
            background: linear-gradient(135deg, #c62828 0%, #8e0000 100%);
            padding: 40px 30px;
            text-align: center;
            color: white;
        }
        
        .logo-icon {
            font-size: 60px;
            color: #fff;
            margin-bottom: 15px;
        }
        
        .login-header h2 {
            margin: 0;
            font-size: 24px;
            font-weight: 600;
        }
        
        .login-header p {
            margin: 10px 0 0;
            opacity: 0.95;
            font-size: 14px;
        }
        
        .login-body {
            padding: 40px 40px 35px;
        }
        
        /* 角色选择 */
        .role-selector {
            display: flex;
            gap: 10px;
            margin-bottom: 25px;
        }
        
        .role-option {
            flex: 1;
            text-align: center;
            padding: 12px 8px;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            cursor: pointer;
            transition: all 0.2s ease;
            background: #fff;
        }
        
        .role-option:hover {
            border-color: #c62828;
            background: #fafafa;
        }
        
        .role-option.active {
            border-color: #c62828;
            background: #fff5f5;
        }
        
        .role-option i {
            font-size: 20px;
            color: #c62828;
            margin-bottom: 5px;
            display: block;
        }
        
        .role-option span {
            font-size: 12px;
            font-weight: 500;
            color: #555;
        }
        
        .form-group {
            margin-bottom: 25px;
            position: relative;
        }
        
        .form-group label {
            font-weight: 600;
            color: #333;
            margin-bottom: 10px;
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 14px;
        }
        
        .form-group label i {
            color: #c62828;
        }
        
        .input-wrapper {
            position: relative;
        }
        
        .input-wrapper .input-icon {
            position: absolute;
            left: 18px;
            top: 50%;
            transform: translateY(-50%);
            color: #999;
            transition: all 0.3s ease;
            z-index: 10;
        }
        
        .input-wrapper:focus-within .input-icon {
            color: #c62828;
        }
        
        .form-control {
            height: 48px;
            padding-left: 45px;
            padding-right: 45px;
            border: 1px solid #ddd;
            border-radius: 8px;
            font-size: 14px;
            transition: all 0.2s ease;
        }
        
        .form-control:focus {
            border-color: #c62828;
            box-shadow: 0 0 0 3px rgba(198, 40, 40, 0.1);
            outline: none;
        }
        
        .form-control::placeholder {
            color: #aaa;
        }
        
        .password-toggle {
            position: absolute;
            right: 18px;
            top: 50%;
            transform: translateY(-50%);
            background: none;
            border: none;
            color: #999;
            cursor: pointer;
            padding: 5px;
            transition: all 0.3s ease;
        }
        
        .password-toggle:hover {
            color: #c62828;
        }
        
        .remember-forgot {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 25px;
            font-size: 14px;
        }
        
        .remember-me {
            display: flex;
            align-items: center;
            gap: 8px;
            cursor: pointer;
        }
        
        .remember-me input {
            width: 18px;
            height: 18px;
            accent-color: #c62828;
        }
        
        .forgot-password {
            color: #c62828;
            text-decoration: none;
            font-weight: 500;
            transition: all 0.3s ease;
        }
        
        .forgot-password:hover {
            color: #8e0000;
            text-decoration: underline;
        }
        
        .btn-login {
            width: 100%;
            height: 48px;
            background: linear-gradient(135deg, #c62828 0%, #8e0000 100%);
            border: none;
            border-radius: 8px;
            color: white;
            font-size: 15px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.2s ease;
            box-shadow: 0 4px 12px rgba(198, 40, 40, 0.3);
        }
        
        .btn-login:hover {
            background: linear-gradient(135deg, #d32f2f 0%, #c62828 100%);
            box-shadow: 0 6px 16px rgba(198, 40, 40, 0.4);
        }
        
        .btn-login:active {
            transform: scale(0.98);
        }
        
        .alert {
            border-radius: 8px;
            margin-top: 20px;
            border: none;
            padding: 12px 15px;
            display: flex;
            align-items: center;
            gap: 8px;
        }
        
        .alert-danger {
            background: #ffebee;
            color: #c62828;
            border-left: 3px solid #c62828;
        }
        
        /* 系统信息 */
        .system-info {
            text-align: center;
            margin-top: 20px;
            padding-top: 15px;
            border-top: 1px solid #eee;
        }
        
        .system-info p {
            font-size: 12px;
            color: #999;
            margin: 0;
        }
        
        /* 响应式 */
        @media (max-width: 480px) {
            .login-container {
                padding: 15px;
            }
            
            .login-body {
                padding: 30px 25px;
            }
            
            .login-header {
                padding: 35px 20px;
            }
            
            .login-header h2 {
                font-size: 22px;
            }
            
            .role-selector {
                gap: 8px;
            }
        }
    </style>
</head>
<body>
    <div class="login-container">
        <div class="login-card">
            <div class="login-header">
                <i class="fas fa-car-alt logo-icon"></i>
                <h2>汽车维修管理系统</h2>
                <p>欢迎登录</p>
            </div>
            <div class="login-body">
                <!-- 角色选择 -->
                <div class="role-selector">
                    <div class="role-option active" data-role="admin">
                        <i class="fas fa-user-shield"></i>
                        <span>管理员</span>
                    </div>
                    <div class="role-option" data-role="mechanic">
                        <i class="fas fa-user-cog"></i>
                        <span>维修员</span>
                    </div>
                    <div class="role-option" data-role="customer">
                        <i class="fas fa-user"></i>
                        <span>客户</span>
                    </div>
                </div>
                
                <form action="${pageContext.request.contextPath}/login" method="post">
                    <div class="form-group">
                        <label for="username"><i class="fas fa-user"></i> 用户名</label>
                        <div class="input-wrapper">
                            <i class="fas fa-user input-icon"></i>
                            <input type="text" class="form-control" id="username" name="username" 
                                   placeholder="请输入您的用户名" required autocomplete="username">
                        </div>
                    </div>
                    <div class="form-group">
                        <label for="password"><i class="fas fa-lock"></i> 密码</label>
                        <div class="input-wrapper">
                            <i class="fas fa-lock input-icon"></i>
                            <input type="password" class="form-control" id="password" name="password" 
                                   placeholder="请输入您的密码" required autocomplete="current-password">
                            <button type="button" class="password-toggle" onclick="togglePassword()">
                                <i class="fas fa-eye" id="toggleIcon"></i>
                            </button>
                        </div>
                    </div>
                    
                    <div class="remember-forgot">
                        <label class="remember-me">
                            <input type="checkbox" name="remember"> 记住我
                        </label>
                        <a href="#" class="forgot-password">忘记密码？</a>
                    </div>
                    
                    <button type="submit" class="btn-login">
                        <i class="fas fa-sign-in-alt"></i> 登录
                    </button>
                </form>
                
                <%
                    if (request.getAttribute("error") != null) {
                %>
                    <div class="alert alert-danger" role="alert">
                        <i class="fas fa-exclamation-triangle"></i>
                        <span><%= request.getAttribute("error") %></span>
                    </div>
                <%
                    }
                %>
                
                <div class="system-info">
                    <p>&copy; 2025 汽车维修管理系统 - 版权所有</p>
                </div>
            </div>
        </div>
    </div>
    
    <script>
        // 角色选择
        document.querySelectorAll('.role-option').forEach(option => {
            option.addEventListener('click', function() {
                document.querySelectorAll('.role-option').forEach(o => o.classList.remove('active'));
                this.classList.add('active');
            });
        });
        
        // 密码显示/隐藏
        function togglePassword() {
            const passwordInput = document.getElementById('password');
            const toggleIcon = document.getElementById('toggleIcon');
            
            if (passwordInput.type === 'password') {
                passwordInput.type = 'text';
                toggleIcon.classList.remove('fa-eye');
                toggleIcon.classList.add('fa-eye-slash');
            } else {
                passwordInput.type = 'password';
                toggleIcon.classList.remove('fa-eye-slash');
                toggleIcon.classList.add('fa-eye');
            }
        }
        
        // 输入框焦点效果
        document.querySelectorAll('.form-control').forEach(input => {
            input.addEventListener('focus', function() {
                this.parentElement.classList.add('focused');
            });
            input.addEventListener('blur', function() {
                this.parentElement.classList.remove('focused');
            });
        });
    </script>
</body>
</html>
