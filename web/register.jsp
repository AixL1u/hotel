<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>用户注册 - 房产中介管理系统</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="auth-container">
        <div class="auth-card card" style="max-width: 500px;">
            <div class="card-body">
                <h2>用户注册</h2>
                
                <% if (request.getAttribute("error") != null) { %>
                    <div class="alert alert-error">
                        <%= request.getAttribute("error") %>
                    </div>
                <% } %>
                
                <form id="registerForm" action="user" method="post">
                    <input type="hidden" name="action" value="register">
                    
                    <div class="form-group">
                        <label for="username">用户名 <span style="color: red;">*</span></label>
                        <input type="text" id="username" name="username" class="form-control" 
                               placeholder="请输入用户名（3-20个字符）" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="password">密码 <span style="color: red;">*</span></label>
                        <input type="password" id="password" name="password" class="form-control" 
                               placeholder="请输入密码（至少6个字符）" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="confirmPassword">确认密码 <span style="color: red;">*</span></label>
                        <input type="password" id="confirmPassword" name="confirmPassword" class="form-control" 
                               placeholder="请再次输入密码" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="realName">真实姓名</label>
                        <input type="text" id="realName" name="realName" class="form-control" 
                               placeholder="请输入真实姓名">
                    </div>
                    
                    <div class="form-group">
                        <label for="phone">手机号</label>
                        <input type="tel" id="phone" name="phone" class="form-control" 
                               placeholder="请输入手机号">
                    </div>
                    
                    <div class="form-group">
                        <label for="email">邮箱</label>
                        <input type="email" id="email" name="email" class="form-control" 
                               placeholder="请输入邮箱地址">
                    </div>
                    
                    <button type="submit" class="btn btn-primary">注 册</button>
                </form>
                
                <div class="auth-links">
                    已有账号？<a href="login.jsp">立即登录</a>
                </div>
                <div class="auth-links" style="margin-top: 10px;">
                    <a href="index.jsp">返回首页</a>
                </div>
            </div>
        </div>
    </div>
    
    <script src="${pageContext.request.contextPath}/js/main.js"></script>
</body>
</html>
