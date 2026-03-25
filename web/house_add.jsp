<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.realestate.entity.User" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>发布房源 - 房产中介管理系统</title>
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
            <h1>发布房源</h1>
            <p>填写房源信息，发布您的房产</p>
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
                    <input type="hidden" name="action" value="add">
                    
                    <div class="form-group">
                        <label for="title">房源标题 <span style="color: red;">*</span></label>
                        <input type="text" id="title" name="title" class="form-control" 
                               placeholder="请输入房源标题，如：精装修三室两厅 南北通透" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="address">详细地址 <span style="color: red;">*</span></label>
                        <input type="text" id="address" name="address" class="form-control" 
                               placeholder="请输入详细地址" required>
                    </div>
                    
                    <div class="form-row">
                        <div class="form-group">
                            <label for="type">房源类型 <span style="color: red;">*</span></label>
                            <select id="type" name="type" class="form-control" required>
                                <option value="">请选择</option>
                                <option value="出售">出售</option>
                                <option value="出租">出租</option>
                            </select>
                        </div>
                        <div class="form-group">
                            <label for="price">价格 <span style="color: red;">*</span></label>
                            <input type="number" id="price" name="price" class="form-control" 
                                   placeholder="出售填总价，出租填月租" step="0.01" required>
                        </div>
                    </div>
                    
                    <div class="form-row">
                        <div class="form-group">
                            <label for="area">面积(m²) <span style="color: red;">*</span></label>
                            <input type="number" id="area" name="area" class="form-control" 
                                   placeholder="建筑面积" step="0.01" required>
                        </div>
                        <div class="form-group">
                            <label for="floor">楼层</label>
                            <input type="text" id="floor" name="floor" class="form-control" 
                                   placeholder="如：15/28层">
                        </div>
                    </div>
                    
                    <div class="form-row-3">
                        <div class="form-group">
                            <label for="rooms">室</label>
                            <select id="rooms" name="rooms" class="form-control">
                                <option value="1">1室</option>
                                <option value="2">2室</option>
                                <option value="3" selected>3室</option>
                                <option value="4">4室</option>
                                <option value="5">5室</option>
                                <option value="6">6室及以上</option>
                            </select>
                        </div>
                        <div class="form-group">
                            <label for="halls">厅</label>
                            <select id="halls" name="halls" class="form-control">
                                <option value="0">0厅</option>
                                <option value="1">1厅</option>
                                <option value="2" selected>2厅</option>
                                <option value="3">3厅</option>
                            </select>
                        </div>
                        <div class="form-group">
                            <label for="bathrooms">卫</label>
                            <select id="bathrooms" name="bathrooms" class="form-control">
                                <option value="1" selected>1卫</option>
                                <option value="2">2卫</option>
                                <option value="3">3卫</option>
                                <option value="4">4卫及以上</option>
                            </select>
                        </div>
                    </div>
                    
                    <div class="form-row">
                        <div class="form-group">
                            <label for="orientation">朝向</label>
                            <select id="orientation" name="orientation" class="form-control">
                                <option value="">请选择</option>
                                <option value="朝南">朝南</option>
                                <option value="朝北">朝北</option>
                                <option value="朝东">朝东</option>
                                <option value="朝西">朝西</option>
                                <option value="南北">南北</option>
                                <option value="东西">东西</option>
                                <option value="东南">东南</option>
                                <option value="西南">西南</option>
                                <option value="东北">东北</option>
                                <option value="西北">西北</option>
                            </select>
                        </div>
                        <div class="form-group">
                            <label for="decoration">装修情况</label>
                            <select id="decoration" name="decoration" class="form-control">
                                <option value="">请选择</option>
                                <option value="毛坯">毛坯</option>
                                <option value="简装">简装</option>
                                <option value="中等装修">中等装修</option>
                                <option value="精装修">精装修</option>
                                <option value="豪华装修">豪华装修</option>
                            </select>
                        </div>
                    </div>
                    
                    <div class="form-group">
                        <label for="image">图片链接</label>
                        <input type="text" id="image" name="image" class="form-control" 
                               placeholder="请输入图片URL地址">
                    </div>
                    
                    <div class="form-group">
                        <label for="description">房源描述</label>
                        <textarea id="description" name="description" class="form-control" 
                                  placeholder="请详细描述房源特点、周边配套等信息"></textarea>
                    </div>
                    
                    <div style="display: flex; gap: 15px; margin-top: 30px;">
                        <button type="submit" class="btn btn-primary">发布房源</button>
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
