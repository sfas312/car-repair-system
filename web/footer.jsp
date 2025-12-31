<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<footer class="footer-modern">
    <div class="container">
        <div class="row align-items-center">
            <div class="col-md-4 text-center text-md-left mb-3 mb-md-0">
                <div class="footer-brand">
                    <i class="fas fa-car-alt"></i>
                    <span>汽车维修管理系统</span>
                </div>
            </div>
            <div class="col-md-4 text-center mb-3 mb-md-0">
                <div class="footer-links">
                    <a href="#"><i class="fas fa-info-circle"></i> 关于我们</a>
                    <span class="divider">|</span>
                    <a href="#"><i class="fas fa-phone"></i> 联系我们</a>
                    <span class="divider">|</span>
                    <a href="#"><i class="fas fa-shield-alt"></i> 隐私政策</a>
                </div>
            </div>
            <div class="col-md-4 text-center text-md-right">
                <div class="footer-copy">
                    &copy; 2025 Car Repair System v2.0
                </div>
            </div>
        </div>
    </div>
</footer>

<style>
    .footer-modern {
        background: linear-gradient(135deg, #1a1a2e 0%, #16213e 100%);
        padding: 25px 0;
        margin-top: 50px;
        border-top: 3px solid #c62828;
    }
    
    .footer-brand {
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 10px;
        color: #fff;
        font-weight: 600;
        font-size: 1.1rem;
    }
    
    @media (min-width: 768px) {
        .footer-brand {
            justify-content: flex-start;
        }
    }
    
    .footer-brand i {
        font-size: 1.5rem;
        color: #c62828;
    }
    
    .footer-links {
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 8px;
        flex-wrap: wrap;
    }
    
    .footer-links a {
        color: rgba(255, 255, 255, 0.7);
        text-decoration: none;
        font-size: 0.85rem;
        transition: all 0.3s ease;
        display: inline-flex;
        align-items: center;
        gap: 5px;
    }
    
    .footer-links a:hover {
        color: #c62828;
    }
    
    .footer-links .divider {
        color: rgba(255, 255, 255, 0.3);
    }
    
    .footer-copy {
        color: rgba(255, 255, 255, 0.5);
        font-size: 0.85rem;
    }
</style>