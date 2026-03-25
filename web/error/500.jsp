<%@ page contentType="text/html;charset=UTF-8" language="java" isErrorPage="true" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>500 - 服务器错误</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="auth-container">
        <div class="card" style="max-width: 500px; text-align: center;">
            <div class="card-body" style="padding: 60px 40px;">
                <div style="font-size: 80px; color: #ff6b6b; margin-bottom: 20px;">500</div>
                <h2 style="margin-bottom: 16px; color: #333;">服务器错误</h2>
                <p style="color: #666; margin-bottom: 30px;">抱歉，服务器出现了一些问题，请稍后重试</p>
                <a href="${pageContext.request.contextPath}/index.jsp" class="btn btn-primary">返回首页</a>
            </div>
        </div>
    </div>
</body>
</html>
