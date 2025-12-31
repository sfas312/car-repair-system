<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.carrepair.entity.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || (!"admin".equals(user.getRole()) && !"customer".equals(user.getRole()))) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>添加反馈 - 汽车维修管理系统</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
    <style>
        .star-rating {
            direction: rtl;
            display: inline-block;
            unicode-bidi: bidi-override;
        }
        .star-rating input[type="radio"] {
            display: none;
        }
        .star-rating label {
            color: #ddd;
            font-size: 2rem;
            padding: 0;
            cursor: pointer;
        }
        .star-rating label:hover,
        .star-rating label:hover ~ label,
        .star-rating input[type="radio"]:checked ~ label {
            color: #ffc107;
        }
    </style>
</head>
<body>
    <%@ include file="../header.jsp" %>
    
    <div class="container mt-5">
        <div class="row">
            <div class="col-md-8 offset-md-2">
                <h2>添加反馈</h2>
                
                <form action="${pageContext.request.contextPath}/feedback/add" method="post">
                    <div class="form-group">
                        <label for="message">留言内容</label>
                        <textarea class="form-control" id="message" name="message" rows="5" placeholder="请分享您的服务体验和建议..." required></textarea>
                    </div>
                    
                    <div class="form-group">
                        <label>满意度评分</label>
                        <div class="star-rating">
                            <input type="radio" id="star5" name="satisfactionScore" value="5" required/><label for="star5" title="5星">★</label>
                            <input type="radio" id="star4" name="satisfactionScore" value="4"/><label for="star4" title="4星">★</label>
                            <input type="radio" id="star3" name="satisfactionScore" value="3"/><label for="star3" title="3星">★</label>
                            <input type="radio" id="star2" name="satisfactionScore" value="2"/><label for="star2" title="2星">★</label>
                            <input type="radio" id="star1" name="satisfactionScore" value="1"/><label for="star1" title="1星">★</label>
                        </div>
                        <div class="mt-2">
                            <span id="rating-text">请选择评分</span>
                        </div>
                    </div>
                    
                    <button type="submit" class="btn btn-primary">提交反馈</button>
                    <a href="${pageContext.request.contextPath}/feedback/my" class="btn btn-secondary">取消</a>
                </form>
                
                <% if (request.getAttribute("error") != null) { %>
                <div class="alert alert-danger mt-3" role="alert">
                    <%= request.getAttribute("error") %>
                </div>
                <% } %>
            </div>
        </div>
    </div>
    
    <script>
        // 更新评分显示文本
        document.querySelectorAll('input[name="satisfactionScore"]').forEach(radio => {
            radio.addEventListener('change', function() {
                const ratingText = document.getElementById('rating-text');
                const rating = this.value;
                let text = '';
                
                switch(rating) {
                    case '1':
                        text = '1星 - 非常不满意';
                        break;
                    case '2':
                        text = '2星 - 不满意';
                        break;
                    case '3':
                        text = '3星 - 一般';
                        break;
                    case '4':
                        text = '4星 - 满意';
                        break;
                    case '5':
                        text = '5星 - 非常满意';
                        break;
                    default:
                        text = '请选择评分';
                }
                
                ratingText.textContent = text;
            });
        });
    </script>
    
    <%@ include file="../footer.jsp" %>
</body>
</html>