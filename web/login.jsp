<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>用户登录 - 房产中介管理系统</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="auth-container">
        <div class="auth-card card">
            <div class="card-body">
                <h2>用户登录</h2>
                
                <% if (request.getAttribute("error") != null) { %>
                    <div class="alert alert-error">
                        <%= request.getAttribute("error") %>
                    </div>
                <% } %>
                
                <% if (request.getAttribute("success") != null) { %>
                    <div class="alert alert-success">
                        <%= request.getAttribute("success") %>
                    </div>
                <% } %>
                
                <form id="loginForm" action="user" method="post">
                    <input type="hidden" name="action" value="login">
                    
                    <div class="form-group">
                        <label for="username">用户名</label>
                        <input type="text" id="username" name="username" class="form-control" 
                               placeholder="请输入用户名" value="<%= request.getAttribute("username") != null ? request.getAttribute("username") : "" %>">
                    </div>
                    
                    <div class="form-group">
                        <label for="password">密码</label>
                        <input type="password" id="password" name="password" class="form-control" 
                               placeholder="请输入密码">
                    </div>
                    
                    <button type="submit" class="btn btn-primary">登 录</button>
                </form>
                
                <div class="auth-links">
                    还没有账号？<a href="register.jsp">立即注册</a>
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
