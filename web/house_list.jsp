<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.realestate.entity.User" %>
<%@ page import="com.realestate.entity.House" %>
<%@ page import="java.util.List" %>
<%@ page import="java.text.DecimalFormat" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>房源列表 - 房产中介管理系统</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <%
        User user = (User) session.getAttribute("user");
        List<House> houses = (List<House>) request.getAttribute("houses");
        String currentType = (String) request.getAttribute("currentType");
        String keyword = (String) request.getAttribute("keyword");
        String minPrice = (String) request.getAttribute("minPrice");
        String maxPrice = (String) request.getAttribute("maxPrice");
        DecimalFormat df = new DecimalFormat("#,##0.00");
    %>
    
    <!-- 导航栏 -->
    <nav class="navbar">
        <div class="navbar-container">
            <a href="index.jsp" class="logo">
                房产中介管理系统
            </a>
            <ul class="nav-links">
                <li><a href="index.jsp">首页</a></li>
                <li><a href="house?action=list" class="<%= currentType == null ? "active" : "" %>">房源列表</a></li>
                <li><a href="house?action=list&type=出售" class="<%= "出售".equals(currentType) ? "active" : "" %>">二手房</a></li>
                <li><a href="house?action=list&type=出租" class="<%= "出租".equals(currentType) ? "active" : "" %>">租房</a></li>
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
        <div class="page-header">
            <h1>
                <% if ("出售".equals(currentType)) { %>
                    二手房出售
                <% } else if ("出租".equals(currentType)) { %>
                    房屋出租
                <% } else { %>
                    全部房源
                <% } %>
            </h1>
            <p>为您找到优质房源</p>
        </div>
        
        <!-- 搜索栏 -->
        <div class="search-bar">
            <form id="searchForm" class="search-form" action="house" method="get">
                <input type="hidden" name="action" value="search">
                <div class="form-group">
                    <label>关键词</label>
                    <input type="text" id="searchKeyword" name="keyword" class="form-control" 
                           placeholder="地址、小区名称" value="<%= keyword != null ? keyword : "" %>">
                </div>
                <div class="form-group">
                    <label>类型</label>
                    <select name="type" class="form-control">
                        <option value="">全部</option>
                        <option value="出售" <%= "出售".equals(currentType) ? "selected" : "" %>>出售</option>
                        <option value="出租" <%= "出租".equals(currentType) ? "selected" : "" %>>出租</option>
                    </select>
                </div>
                <div class="form-group">
                    <label>最低价格</label>
                    <input type="number" name="minPrice" class="form-control" 
                           placeholder="最低价格" value="<%= minPrice != null ? minPrice : "" %>">
                </div>
                <div class="form-group">
                    <label>最高价格</label>
                    <input type="number" name="maxPrice" class="form-control" 
                           placeholder="最高价格" value="<%= maxPrice != null ? maxPrice : "" %>">
                </div>
                <button type="submit" class="btn btn-primary">搜索</button>
                <a href="house?action=list" class="btn btn-secondary">重置</a>
            </form>
        </div>
        
        <!-- 房源列表 -->
        <% if (houses != null && !houses.isEmpty()) { %>
            <div class="house-grid">
                <% for (House house : houses) { %>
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
        <% } else { %>
            <div class="empty-state">
                <div class="icon">&#128194;</div>
                <h3>暂无房源</h3>
                <p>没有找到符合条件的房源</p>
                <a href="house?action=list" class="btn btn-primary">查看全部房源</a>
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
