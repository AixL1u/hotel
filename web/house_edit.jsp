<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.realestate.entity.User" %>
<%@ page import="com.realestate.entity.House" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>编辑房源 - 房产中介管理系统</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <%
        User user = (User) session.getAttribute("user");
        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        House house = (House) request.getAttribute("house");
        if (house == null) {
            response.sendRedirect("house?action=myHouses");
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
            <h1>编辑房源</h1>
            <p>修改房源信息</p>
        </div>
        
        <div class="card" style="max-width: 900px; margin: 0 auto;">
            <div class="card-header">
                <h2>房源信息</h2>
            </div>
            <div class="card-body">
                <% if (request.getAttribute("error") != null) { %>
                    <div class="alert alert-error">
                        <%= request.getAttribute("error") %>
                    </div>
                <% } %>
                
                <form id="houseForm" action="house" method="post">
                    <input type="hidden" name="action" value="update">
                    <input type="hidden" name="id" value="<%= house.getId() %>">
                    
                    <div class="form-group">
                        <label for="title">房源标题 <span style="color: red;">*</span></label>
                        <input type="text" id="title" name="title" class="form-control" 
                               value="<%= house.getTitle() %>" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="address">详细地址 <span style="color: red;">*</span></label>
                        <input type="text" id="address" name="address" class="form-control" 
                               value="<%= house.getAddress() %>" required>
                    </div>
                    
                    <div class="form-row">
                        <div class="form-group">
                            <label for="type">房源类型 <span style="color: red;">*</span></label>
                            <select id="type" name="type" class="form-control" required>
                                <option value="出售" <%= "出售".equals(house.getType()) ? "selected" : "" %>>出售</option>
                                <option value="出租" <%= "出租".equals(house.getType()) ? "selected" : "" %>>出租</option>
                            </select>
                        </div>
                        <div class="form-group">
                            <label for="price">价格 <span style="color: red;">*</span></label>
                            <input type="number" id="price" name="price" class="form-control" 
                                   value="<%= house.getPrice() %>" step="0.01" required>
                        </div>
                    </div>
                    
                    <div class="form-row">
                        <div class="form-group">
                            <label for="area">面积(m²) <span style="color: red;">*</span></label>
                            <input type="number" id="area" name="area" class="form-control" 
                                   value="<%= house.getArea() %>" step="0.01" required>
                        </div>
                        <div class="form-group">
                            <label for="floor">楼层</label>
                            <input type="text" id="floor" name="floor" class="form-control" 
                                   value="<%= house.getFloor() != null ? house.getFloor() : "" %>">
                        </div>
                    </div>
                    
                    <div class="form-row-3">
                        <div class="form-group">
                            <label for="rooms">室</label>
                            <select id="rooms" name="rooms" class="form-control">
                                <% for (int i = 1; i <= 6; i++) { %>
                                    <option value="<%= i %>" <%= house.getRooms() == i ? "selected" : "" %>><%= i %>室<%= i == 6 ? "及以上" : "" %></option>
                                <% } %>
                            </select>
                        </div>
                        <div class="form-group">
                            <label for="halls">厅</label>
                            <select id="halls" name="halls" class="form-control">
                                <% for (int i = 0; i <= 3; i++) { %>
                                    <option value="<%= i %>" <%= house.getHalls() == i ? "selected" : "" %>><%= i %>厅</option>
                                <% } %>
                            </select>
                        </div>
                        <div class="form-group">
                            <label for="bathrooms">卫</label>
                            <select id="bathrooms" name="bathrooms" class="form-control">
                                <% for (int i = 1; i <= 4; i++) { %>
                                    <option value="<%= i %>" <%= house.getBathrooms() == i ? "selected" : "" %>><%= i %>卫<%= i == 4 ? "及以上" : "" %></option>
                                <% } %>
                            </select>
                        </div>
                    </div>
                    
                    <div class="form-row">
                        <div class="form-group">
                            <label for="orientation">朝向</label>
                            <select id="orientation" name="orientation" class="form-control">
                                <option value="">请选择</option>
                                <%
                                    String[] orientations = {"朝南", "朝北", "朝东", "朝西", "南北", "东西", "东南", "西南", "东北", "西北"};
                                    for (String o : orientations) {
                                %>
                                    <option value="<%= o %>" <%= o.equals(house.getOrientation()) ? "selected" : "" %>><%= o %></option>
                                <% } %>
                            </select>
                        </div>
                        <div class="form-group">
                            <label for="decoration">装修情况</label>
                            <select id="decoration" name="decoration" class="form-control">
                                <option value="">请选择</option>
                                <%
                                    String[] decorations = {"毛坯", "简装", "中等装修", "精装修", "豪华装修"};
                                    for (String d : decorations) {
                                %>
                                    <option value="<%= d %>" <%= d.equals(house.getDecoration()) ? "selected" : "" %>><%= d %></option>
                                <% } %>
                            </select>
                        </div>
                    </div>
                    
                    <div class="form-row">
                        <div class="form-group">
                            <label for="image">图片链接</label>
                            <input type="text" id="image" name="image" class="form-control" 
                                   value="<%= house.getImage() != null ? house.getImage() : "" %>">
                        </div>
                        <div class="form-group">
                            <label for="status">状态</label>
                            <select id="status" name="status" class="form-control">
                                <option value="1" <%= house.getStatus() == 1 ? "selected" : "" %>>上架</option>
                                <option value="0" <%= house.getStatus() == 0 ? "selected" : "" %>>下架</option>
                            </select>
                        </div>
                    </div>
                    
                    <div class="form-group">
                        <label for="description">房源描述</label>
                        <textarea id="description" name="description" class="form-control"><%= house.getDescription() != null ? house.getDescription() : "" %></textarea>
                    </div>
                    
                    <div style="display: flex; gap: 15px; margin-top: 30px;">
                        <button type="submit" class="btn btn-primary">保存修改</button>
                        <button type="button" onclick="goBack()" class="btn btn-secondary">取消</button>
                    </div>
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
