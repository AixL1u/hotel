<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.realestate.entity.User" %>
<%@ page import="com.realestate.entity.House" %>
<%@ page import="java.util.List" %>
<%@ page import="java.text.DecimalFormat" %>
<%@ page import="java.text.SimpleDateFormat" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>我的房源 - 房产中介管理系统</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <%
        User user = (User) session.getAttribute("user");
        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        List<House> houses = (List<House>) request.getAttribute("houses");
        DecimalFormat df = new DecimalFormat("#,##0.00");
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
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
                <li><a href="house?action=myHouses" class="active">我的房源</a></li>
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
            <h1><%= user.getRole() == 1 ? "房源管理" : "我的房源" %></h1>
            <p><%= user.getRole() == 1 ? "管理所有房源信息" : "管理您发布的房源" %></p>
        </div>
        
        <div style="margin-bottom: 20px;">
            <a href="house_add.jsp" class="btn btn-primary">发布新房源</a>
        </div>
        
        <% if (houses != null && !houses.isEmpty()) { %>
            <div class="table-container">
                <table class="table">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>标题</th>
                            <th>类型</th>
                            <th>价格</th>
                            <th>面积</th>
                            <th>状态</th>
                            <th>发布时间</th>
                            <th>操作</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (House house : houses) { %>
                            <tr>
                                <td><%= house.getId() %></td>
                                <td>
                                    <a href="house?action=detail&id=<%= house.getId() %>" style="color: #667eea;">
                                        <%= house.getTitle().length() > 20 ? house.getTitle().substring(0, 20) + "..." : house.getTitle() %>
                                    </a>
                                </td>
                                <td>
                                    <span class="house-type-badge <%= "出售".equals(house.getType()) ? "sale" : "rent" %>" 
                                          style="position: static;">
                                        <%= house.getType() %>
                                    </span>
                                </td>
                                <td><%= df.format(house.getPrice()) %><%= "出租".equals(house.getType()) ? "/月" : "" %></td>
                                <td><%= house.getArea() %>m²</td>
                                <td>
                                    <span class="house-status-badge <%= house.getStatus() == 1 ? "active" : "inactive" %>" 
                                          style="position: static;">
                                        <%= house.getStatus() == 1 ? "上架" : "下架" %>
                                    </span>
                                </td>
                                <td><%= house.getCreateTime() != null ? sdf.format(house.getCreateTime()) : "-" %></td>
                                <td>
                                    <a href="house?action=edit&id=<%= house.getId() %>" class="btn btn-secondary btn-sm">编辑</a>
                                    <a href="house?action=toggleStatus&id=<%= house.getId() %>" 
                                       class="btn btn-warning btn-sm btn-toggle-status" 
                                       data-status="<%= house.getStatus() %>">
                                        <%= house.getStatus() == 1 ? "下架" : "上架" %>
                                    </a>
                                    <a href="house?action=delete&id=<%= house.getId() %>" 
                                       class="btn btn-danger btn-sm btn-delete">删除</a>
                                </td>
                            </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        <% } else { %>
            <div class="empty-state">
                <div class="icon">&#128194;</div>
                <h3>暂无房源</h3>
                <p>您还没有发布任何房源</p>
                <a href="house_add.jsp" class="btn btn-primary">发布房源</a>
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
