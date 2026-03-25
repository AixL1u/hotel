<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.realestate.entity.User" %>
<%@ page import="com.realestate.dao.HouseDao" %>
<%@ page import="com.realestate.entity.House" %>
<%@ page import="java.util.List" %>
<%@ page import="java.text.DecimalFormat" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>房产中介管理系统 - 首页</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <%
        User user = (User) session.getAttribute("user");
        HouseDao houseDao = new HouseDao();
        List<House> latestHouses = houseDao.findActive();
        if (latestHouses.size() > 6) {
            latestHouses = latestHouses.subList(0, 6);
        }
        DecimalFormat df = new DecimalFormat("#,##0.00");
    %>
    
    <!-- 导航栏 -->
    <nav class="navbar">
        <div class="navbar-container">
            <a href="index.jsp" class="logo">
                房产中介管理系统
            </a>
            <ul class="nav-links">
                <li><a href="index.jsp" class="active">首页</a></li>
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
    
    <!-- 首页横幅 -->
    <div class="hero">
        <h1>找到您理想的家</h1>
        <p>专业的房产中介服务，为您提供最优质的房源信息</p>
        
        <form class="hero-search" action="house" method="get">
            <input type="hidden" name="action" value="search">
            <input type="text" name="keyword" placeholder="输入地址、小区名称搜索房源...">
            <button type="submit" class="btn btn-primary">搜索房源</button>
        </form>
        
        <!-- 特色区域 -->
        <div class="features">
            <div class="feature-card">
                <div class="icon">&#127968;</div>
                <h3>海量房源</h3>
                <p>覆盖全城优质房源，满足您的各种需求</p>
            </div>
            <div class="feature-card">
                <div class="icon">&#128176;</div>
                <h3>真实价格</h3>
                <p>所有房源价格真实透明，无隐藏费用</p>
            </div>
            <div class="feature-card">
                <div class="icon">&#128100;</div>
                <h3>专业服务</h3>
                <p>专业经纪人一对一服务，全程陪同看房</p>
            </div>
        </div>
    </div>
    
    <!-- 最新房源 -->
    <div class="container">
        <div class="page-header">
            <h1>最新房源</h1>
            <p>为您精选最新上架的优质房源</p>
        </div>
        
        <% if (latestHouses != null && !latestHouses.isEmpty()) { %>
            <div class="house-grid">
                <% for (House house : latestHouses) { %>
                    <div class="house-card">
                        <div class="house-image">
                            <% if (house.getImage() != null && !house.getImage().isEmpty()) { %>
                                <img src="<%= house.getImage() %>" alt="<%= house.getTitle() %>">
                            <% } else { %>
                                &#127968;
                            <% } %>
                            <span class="house-type-badge <%= "出售".equals(house.getType()) ? "sale" : "rent" %>">
                                <%= house.getType() %>
                            </span>
                        </div>
                        <div class="house-info">
                            <h3 class="house-title"><%= house.getTitle() %></h3>
                            <p class="house-address">&#128205; <%= house.getAddress() %></p>
                            <div class="house-meta">
                                <span><%= house.getLayout() %></span>
                                <span><%= house.getArea() %>m²</span>
                                <span><%= house.getFloor() != null ? house.getFloor() : "-" %></span>
                                <span><%= house.getOrientation() != null ? house.getOrientation() : "-" %></span>
                            </div>
                            <div class="house-price">
                                <%= df.format(house.getPrice()) %>
                                <span class="unit"><%= "出租".equals(house.getType()) ? "元/月" : "元" %></span>
                            </div>
                            <div class="house-actions">
                                <a href="house?action=detail&id=<%= house.getId() %>" class="btn btn-primary btn-sm">查看详情</a>
                            </div>
                        </div>
                    </div>
                <% } %>
            </div>
            
            <div style="text-align: center; margin-top: 40px;">
                <a href="house?action=list" class="btn btn-primary">查看更多房源</a>
            </div>
        <% } else { %>
            <div class="empty-state">
                <div class="icon">&#128194;</div>
                <h3>暂无房源</h3>
                <p>目前还没有房源信息</p>
                <% if (user != null) { %>
                    <a href="house_add.jsp" class="btn btn-primary">发布房源</a>
                <% } %>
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
