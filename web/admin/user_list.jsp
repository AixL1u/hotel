<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.realestate.entity.User" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>用户管理 - 房产中介管理系统</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <%
        User user = (User) session.getAttribute("user");
        if (user == null || user.getRole() != 1) {
            response.sendRedirect("../login.jsp");
            return;
        }
        List<User> users = (List<User>) request.getAttribute("users");
    %>
    
    <!-- 导航栏 -->
    <nav class="navbar">
        <div class="navbar-container">
            <a href="../index.jsp" class="logo">
                房产中介管理系统
            </a>
            <ul class="nav-links">
                <li><a href="../index.jsp">首页</a></li>
                <li><a href="../house?action=list">房源列表</a></li>
                <li><a href="../house?action=myHouses">房源管理</a></li>
                <li><a href="../user?action=list" class="active">用户管理</a></li>
            </ul>
            <div class="nav-user">
                <span class="username">管理员：<%= user.getUsername() %></span>
                <a href="../user?action=logout" class="btn btn-secondary btn-sm">退出</a>
            </div>
        </div>
    </nav>
    
    <div class="container">
        <div class="page-header">
            <h1>用户管理</h1>
            <p>管理系统所有用户</p>
        </div>
        
        <% if (users != null && !users.isEmpty()) { %>
            <div class="table-container">
                <table class="table">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>用户名</th>
                            <th>真实姓名</th>
                            <th>手机号</th>
                            <th>邮箱</th>
                            <th>角色</th>
                            <th>操作</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (User u : users) { %>
                            <tr>
                                <td><%= u.getId() %></td>
                                <td><%= u.getUsername() %></td>
                                <td><%= u.getRealName() != null ? u.getRealName() : "-" %></td>
                                <td><%= u.getPhone() != null ? u.getPhone() : "-" %></td>
                                <td><%= u.getEmail() != null ? u.getEmail() : "-" %></td>
                                <td>
                                    <span class="house-status-badge <%= u.getRole() == 1 ? "active" : "inactive" %>" 
                                          style="position: static;">
                                        <%= u.getRole() == 1 ? "管理员" : "普通用户" %>
                                    </span>
                                </td>
                                <td>
                                    <% if (u.getId() != user.getId()) { %>
                                        <a href="../user?action=delete&id=<%= u.getId() %>" 
                                           class="btn btn-danger btn-sm btn-delete">删除</a>
                                    <% } else { %>
                                        <span style="color: #888;">当前用户</span>
                                    <% } %>
                                </td>
                            </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        <% } else { %>
            <div class="empty-state">
                <div class="icon">&#128100;</div>
                <h3>暂无用户</h3>
                <p>系统中还没有用户</p>
            </div>
        <% } %>
    </div>
    
    <!-- 页脚 -->
    <footer class="footer">
        <p>&copy; 2025 房产中介管理系统 - Java Web课程设计</p>
    </footer>
    
    <script src="${pageContext.request.contextPath}/js/main.js"></script>
</body>
</html>
