# 房产中介管理系统

## 项目简介

这是一个基于Java Web技术开发的房产中介管理系统，是《Java企业级Web应用技术》课程设计项目。系统实现了房源信息的发布、查询、管理等功能，采用JSP + Servlet + JDBC技术栈开发。

## 技术栈

- **前端**: JSP、HTML5、CSS3、JavaScript
- **后端**: Java Servlet、JDBC
- **数据库**: MySQL 8.0
- **服务器**: Apache Tomcat 9.x
- **开发工具**: IntelliJ IDEA

## 功能模块

### 1. 用户管理
- 用户注册
- 用户登录/登出
- 个人信息管理
- 用户列表管理（管理员）

### 2. 房源管理
- 房源列表展示
- 房源详情查看
- 房源搜索（关键词、类型、价格区间）
- 房源发布（需登录）
- 房源编辑（需登录）
- 房源删除（需登录）
- 房源上架/下架

### 3. 系统功能
- 字符编码过滤器
- 登录验证过滤器
- 错误页面处理

## 项目结构

```
hotel/
├── sql/                          # 数据库脚本
│   └── realestate.sql           # 建库建表脚本
├── src/
│   └── com/realestate/
│       ├── dao/                  # 数据访问层
│       │   ├── UserDao.java
│       │   └── HouseDao.java
│       ├── entity/               # 实体类
│       │   ├── User.java
│       │   └── House.java
│       ├── filter/               # 过滤器
│       │   ├── EncodingFilter.java
│       │   └── LoginFilter.java
│       ├── servlet/              # Servlet控制器
│       │   ├── UserServlet.java
│       │   └── HouseServlet.java
│       └── util/                 # 工具类
│           └── DBUtil.java
├── web/
│   ├── admin/                    # 管理员页面
│   │   └── user_list.jsp
│   ├── css/                      # 样式文件
│   │   └── style.css
│   ├── error/                    # 错误页面
│   │   ├── 404.jsp
│   │   └── 500.jsp
│   ├── js/                       # JavaScript文件
│   │   └── main.js
│   ├── WEB-INF/
│   │   └── web.xml              # Web配置文件
│   ├── index.jsp                 # 首页
│   ├── login.jsp                 # 登录页
│   ├── register.jsp              # 注册页
│   ├── house_list.jsp            # 房源列表
│   ├── house_detail.jsp          # 房源详情
│   ├── house_add.jsp             # 发布房源
│   ├── house_edit.jsp            # 编辑房源
│   ├── my_houses.jsp             # 我的房源
│   └── profile.jsp               # 个人中心
└── README.md
```

## 数据库配置

1. 创建MySQL数据库，执行 `sql/realestate.sql` 脚本
2. 修改 `src/com/realestate/util/DBUtil.java` 中的数据库连接配置：

```java
private static final String URL = "jdbc:mysql://localhost:3306/realestate?useSSL=false&serverTimezone=UTC&characterEncoding=utf8";
private static final String USERNAME = "root";
private static final String PASSWORD = "root";  // 修改为你的数据库密码
```

## 运行说明

1. 确保已安装 JDK 8+ 和 MySQL 8.0+
2. 确保已安装 Apache Tomcat 9.x
3. 导入项目到 IntelliJ IDEA
4. 添加 MySQL JDBC 驱动到项目依赖
5. 执行数据库脚本创建数据库和表
6. 配置 Tomcat 服务器
7. 部署并运行项目

## 测试账号

| 用户名 | 密码 | 角色 |
|--------|------|------|
| admin | admin123 | 管理员 |
| zhangsan | 123456 | 普通用户 |
| lisi | 123456 | 普通用户 |

## 页面预览

- 首页：展示最新房源，提供搜索功能
- 房源列表：支持按类型、价格筛选
- 房源详情：展示房源完整信息
- 用户中心：管理个人信息和发布的房源

## 注意事项

1. 需要将 MySQL JDBC 驱动（mysql-connector-java-8.x.jar）添加到项目的 lib 目录或 WEB-INF/lib 目录
2. 确保 MySQL 服务已启动
3. 首次运行前需要执行数据库脚本

## 作者

Java Web课程设计

## 许可证

MIT License
