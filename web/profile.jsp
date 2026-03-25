<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.realestate.entity.User" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>个人中心 - 房产中介管理系统</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <%
        User user = (User) session.getAttribute("user");
        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }
    %>
    
    <!-- 导航栏 -->
    <nav class="navbar">
        <div class="navbar-container">
            <a href="index.jsp" class="logo">
                房产中介管理系统
            </a>
            <ul class="nav-links">
                <li><a href="index.jsp">首页</a></li>
                <li><a href="house?action=list">房源列表</a></li>
                <li><a href="house?action=list&type=出售">二手房</a></li>
                <li><a href="house?action=list&type=出租">租房</a></li>
                <li><a href="house?action=myHouses">我的房源</a></li>
            </ul>
            <div class="nav-user">
                <span class="username">欢迎，<%= user.getRealName() != null && !user.getRealName().isEmpty() ? user.getRealName() : user.getUsername() %></span>
                <% if (user.getRole() == 1) { %>
                    <a href="user?action=list" class="btn btn-secondary btn-sm">管理后台</a>
                <% } %>
                <a href="user?action=logout" class="btn btn-secondary btn-sm">退出</a>
            </div>
        </div>
    </nav>
    
    <div class="container">
        <div class="page-header">
            <h1>个人中心</h1>
            <p>管理您的账户信息</p>
        </div>
        
        <div class="card" style="max-width: 600px; margin: 0 auto;">
            <div class="card-header">
                <h2>个人信息</h2>
            </div>
            <div class="card-body">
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
                
                <form action="user" method="post">
                    <input type="hidden" name="action" value="update">
                    
                    <div class="form-group">
                        <label>用户名</label>
                        <input type="text" class="form-control" value="<%= user.getUsername() %>" disabled>
                        <small style="color: #888;">用户名不可修改</small>
                    </div>
                    
                    <div class="form-group">
                        <label for="realName">真实姓名</label>
                        <input type="text" id="realName" name="realName" class="form-control" 
                               value="<%= user.getRealName() != null ? user.getRealName() : "" %>"
                               placeholder="请输入真实姓名">
                    </div>
                    
                    <div class="form-group">
                        <label for="phone">手机号</label>
                        <input type="tel" id="phone" name="phone" class="form-control" 
                               value="<%= user.getPhone() != null ? user.getPhone() : "" %>"
                               placeholder="请输入手机号">
                    </div>
                    
                    <div class="form-group">
                        <label for="email">邮箱</label>
                        <input type="email" id="email" name="email" class="form-control" 
                               value="<%= user.getEmail() != null ? user.getEmail() : "" %>"
                               placeholder="请输入邮箱地址">
                    </div>
                    
                    <div class="form-group">
                        <label>账户类型</label>
                        <input type="text" class="form-control" 
                               value="<%= user.getRole() == 1 ? "管理员" : "普通用户" %>" disabled>
                    </div>
                    
                    <button type="submit" class="btn btn-primary">保存修改</button>
                </form>
            </div>
        </div>
    </div>
    
    <!-- 页脚 -->
    <footer class="footer">
        <p>&copy; 2025 房产中介管理系统 - Java Web课程设计</p>
    </footer>
    
    <script src="${pageContext.request.contextPath}/js/main.js"></script>
</body>
</html>
