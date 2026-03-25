<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.realestate.entity.User" %>
<%@ page import="com.realestate.entity.House" %>
<%@ page import="com.realestate.dao.UserDao" %>
<%@ page import="java.text.DecimalFormat" %>
<%@ page import="java.text.SimpleDateFormat" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>房源详情 - 房产中介管理系统</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <%
        User user = (User) session.getAttribute("user");
        House house = (House) request.getAttribute("house");
        DecimalFormat df = new DecimalFormat("#,##0.00");
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm");
        
        User publisher = null;
        if (house != null && house.getUserId() > 0) {
            UserDao userDao = new UserDao();
            publisher = userDao.findById(house.getUserId());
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
                <% if (user != null) { %>
                    <li><a href="house?action=myHouses">我的房源</a></li>
                <% } %>
            </ul>
            <div class="nav-user">
                <% if (user != null) { %>
                    <span class="username">欢迎，<%= user.getRealName() != null && !user.getRealName().isEmpty() ? user.getRealName() : user.getUsername() %></span>
                    <% if (user.getRole() == 1) { %>
                        <a href="user?action=list" class="btn btn-secondary btn-sm">管理后台</a>
                    <% } %>
                    <a href="user?action=logout" class="btn btn-secondary btn-sm">退出</a>
                <% } else { %>
                    <a href="login.jsp" class="btn btn-secondary btn-sm">登录</a>
                    <a href="register.jsp" class="btn btn-primary btn-sm">注册</a>
                <% } %>
            </div>
        </div>
    </nav>
    
    <div class="container">
        <% if (house != null) { %>
            <div class="detail-container">
                <div class="detail-main">
                    <div class="detail-image">
                        <% if (house.getImage() != null && !house.getImage().isEmpty()) { %>
                            <img src="<%= house.getImage() %>" alt="<%= house.getTitle() %>">
                        <% } else { %>
                            &#127968;
                        <% } %>
                    </div>
                    <div class="detail-content">
                        <h1 class="detail-title"><%= house.getTitle() %></h1>
                        
                        <div class="detail-meta">
                            <div class="detail-meta-item">
                                <div class="label">户型</div>
                                <div class="value"><%= house.getLayout() %></div>
                            </div>
                            <div class="detail-meta-item">
                                <div class="label">面积</div>
                                <div class="value"><%= house.getArea() %>m²</div>
                            </div>
                            <div class="detail-meta-item">
                                <div class="label">楼层</div>
                                <div class="value"><%= house.getFloor() != null ? house.getFloor() : "-" %></div>
                            </div>
                            <div class="detail-meta-item">
                                <div class="label">朝向</div>
                                <div class="value"><%= house.getOrientation() != null ? house.getOrientation() : "-" %></div>
                            </div>
                        </div>
                        
                        <div class="detail-description">
                            <h3>房源信息</h3>
                            <table class="table" style="margin-bottom: 24px;">
                                <tr>
                                    <td style="width: 100px; color: #888;">地址</td>
                                    <td><%= house.getAddress() %></td>
                                </tr>
                                <tr>
                                    <td style="color: #888;">类型</td>
                                    <td><%= house.getType() %></td>
                                </tr>
                                <tr>
                                    <td style="color: #888;">装修</td>
                                    <td><%= house.getDecoration() != null ? house.getDecoration() : "-" %></td>
                                </tr>
                                <tr>
                                    <td style="color: #888;">发布时间</td>
                                    <td><%= house.getCreateTime() != null ? sdf.format(house.getCreateTime()) : "-" %></td>
                                </tr>
                            </table>
                            
                            <h3>房源描述</h3>
                            <p><%= house.getDescription() != null && !house.getDescription().isEmpty() ? house.getDescription() : "暂无描述" %></p>
                        </div>
                    </div>
                </div>
                
                <div class="detail-sidebar">
                    <div class="price-card">
                        <div class="price"><%= df.format(house.getPrice()) %></div>
                        <div class="unit"><%= "出租".equals(house.getType()) ? "元/月" : "元" %></div>
                        
                        <% if (user != null) { %>
                            <a href="tel:13800000000" class="btn btn-primary">立即咨询</a>
                        <% } else { %>
                            <a href="login.jsp" class="btn btn-primary">登录后咨询</a>
                        <% } %>
                        <button onclick="goBack()" class="btn btn-secondary">返回列表</button>
                        
                        <div class="contact-info">
                            <h4>联系方式</h4>
                            <% if (publisher != null) { %>
                                <p>发布人：<%= publisher.getRealName() != null ? publisher.getRealName() : publisher.getUsername() %></p>
                                <% if (user != null && publisher.getPhone() != null) { %>
                                    <p>电话：<%= publisher.getPhone() %></p>
                                <% } else { %>
                                    <p>电话：登录后可见</p>
                                <% } %>
                            <% } else { %>
                                <p>联系电话：13800000000</p>
                            <% } %>
                        </div>
                    </div>
                </div>
            </div>
        <% } else { %>
            <div class="empty-state">
                <div class="icon">&#128533;</div>
                <h3>房源不存在</h3>
                <p>该房源可能已被删除或下架</p>
                <a href="house?action=list" class="btn btn-primary">返回房源列表</a>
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
