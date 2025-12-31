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
            display: inline-flex;
            gap: 5px;
        }
        .star-rating input[type="radio"] {
            display: none;
        }
        .star-rating label {
            color: #ddd;
            font-size: 2.5rem;
            padding: 0;
            cursor: pointer;
            transition: all 0.2s ease;
        }
        .star-rating label:hover,
        .star-rating label:hover ~ label,
        .star-rating input[type="radio"]:checked ~ label {
            color: #ffc107;
            transform: scale(1.1);
        }
        .rating-display {
            padding: 10px 20px;
            background: linear-gradient(135deg, rgba(198, 40, 40, 0.1) 0%, rgba(255, 255, 255, 0) 100%);
            border-radius: 10px;
            display: inline-block;
            margin-top: 10px;
            font-weight: 600;
            color: var(--primary-color);
        }
    </style>
</head>
<body>
    <%@ include file="../header.jsp" %>
    
    <div class="container page-container">
        <div class="row">
            <div class="col-md-8 offset-md-2">
                <div class="page-header">
                    <h2 class="page-title"><i class="fas fa-comment-dots"></i> 添加反馈</h2>
                    <p class="page-subtitle">分享您的服务体验，帮助我们改进服务质量</p>
                </div>
                
                <% if (request.getAttribute("error") != null) { %>
                <div class="alert alert-danger alert-dismissible fade show" role="alert">
                    <i class="fas fa-exclamation-circle"></i> <%= request.getAttribute("error") %>
                    <button type="button" class="close" data-dismiss="alert" aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>
                </div>
                <% } %>
                
                <div class="card card-custom animate-fade-in">
                    <div class="card-header">
                        <i class="fas fa-edit"></i> 反馈表单
                    </div>
                    <div class="card-body">
                        <form action="${pageContext.request.contextPath}/feedback/add" method="post" class="form-custom">
                            <div class="form-group">
                                <label for="message"><i class="fas fa-pencil-alt"></i> 留言内容</label>
                                <textarea class="form-control" id="message" name="message" rows="5" placeholder="请分享您的服务体验和建议..." required></textarea>
                            </div>
                            
                            <div class="form-group text-center">
                                <label class="d-block mb-3"><i class="fas fa-star"></i> 满意度评分</label>
                                <div class="star-rating">
                                    <input type="radio" id="star5" name="satisfactionScore" value="5" required/><label for="star5" title="5星 - 非常满意">&#9733;</label>
                                    <input type="radio" id="star4" name="satisfactionScore" value="4"/><label for="star4" title="4星 - 满意">&#9733;</label>
                                    <input type="radio" id="star3" name="satisfactionScore" value="3"/><label for="star3" title="3星 - 一般">&#9733;</label>
                                    <input type="radio" id="star2" name="satisfactionScore" value="2"/><label for="star2" title="2星 - 不满意">&#9733;</label>
                                    <input type="radio" id="star1" name="satisfactionScore" value="1"/><label for="star1" title="1星 - 非常不满意">&#9733;</label>
                                </div>
                                <div class="rating-display">
                                    <span id="rating-text"><i class="fas fa-hand-point-up"></i> 请点击星星评分</span>
                                </div>
                            </div>
                            
                            <div class="text-center mt-4">
                                <button type="submit" class="btn btn-custom btn-primary-custom">
                                    <i class="fas fa-paper-plane"></i> 提交反馈
                                </button>
                                <a href="${pageContext.request.contextPath}/feedback/my" class="btn btn-custom btn-secondary ml-2">
                                    <i class="fas fa-times"></i> 取消
                                </a>
                            </div>
                        </form>
                    </div>
                </div>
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
                        text = '<i class="fas fa-frown"></i> 1星 - 非常不满意';
                        break;
                    case '2':
                        text = '<i class="fas fa-meh"></i> 2星 - 不满意';
                        break;
                    case '3':
                        text = '<i class="fas fa-meh-blank"></i> 3星 - 一般';
                        break;
                    case '4':
                        text = '<i class="fas fa-smile"></i> 4星 - 满意';
                        break;
                    case '5':
                        text = '<i class="fas fa-grin-stars"></i> 5星 - 非常满意';
                        break;
                    default:
                        text = '<i class="fas fa-hand-point-up"></i> 请点击星星评分';
                }
                
                ratingText.innerHTML = text;
            });
        });
    </script>
    
    <%@ include file="../footer.jsp" %>
</body>
</html>