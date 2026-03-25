-- 房产中介管理系统数据库脚本
-- 创建数据库
CREATE DATABASE IF NOT EXISTS realestate DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE realestate;

-- 用户表
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user` (
    `id` INT PRIMARY KEY AUTO_INCREMENT COMMENT '用户ID',
    `username` VARCHAR(50) NOT NULL UNIQUE COMMENT '用户名',
    `password` VARCHAR(100) NOT NULL COMMENT '密码',
    `real_name` VARCHAR(50) COMMENT '真实姓名',
    `phone` VARCHAR(20) COMMENT '手机号',
    `email` VARCHAR(100) COMMENT '邮箱',
    `role` INT DEFAULT 0 COMMENT '角色：0-普通用户, 1-管理员',
    `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户表';

-- 房源表
DROP TABLE IF EXISTS `house`;
CREATE TABLE `house` (
    `id` INT PRIMARY KEY AUTO_INCREMENT COMMENT '房源ID',
    `title` VARCHAR(200) NOT NULL COMMENT '房源标题',
    `address` VARCHAR(500) NOT NULL COMMENT '地址',
    `price` DECIMAL(12,2) NOT NULL COMMENT '价格',
    `area` DOUBLE NOT NULL COMMENT '面积(平方米)',
    `rooms` INT DEFAULT 1 COMMENT '房间数',
    `halls` INT DEFAULT 1 COMMENT '厅数',
    `bathrooms` INT DEFAULT 1 COMMENT '卫生间数',
    `floor` VARCHAR(50) COMMENT '楼层信息',
    `orientation` VARCHAR(20) COMMENT '朝向',
    `decoration` VARCHAR(50) COMMENT '装修情况',
    `type` VARCHAR(20) NOT NULL COMMENT '类型：出售/出租',
    `description` TEXT COMMENT '描述',
    `image` VARCHAR(500) COMMENT '图片路径',
    `status` INT DEFAULT 1 COMMENT '状态：0-下架, 1-上架',
    `user_id` INT COMMENT '发布者ID',
    `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    FOREIGN KEY (`user_id`) REFERENCES `user`(`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='房源表';

-- 插入测试数据
-- 管理员账号：admin/admin123
INSERT INTO `user` (`username`, `password`, `real_name`, `phone`, `email`, `role`) VALUES
('admin', 'admin123', '系统管理员', '13800000000', 'admin@realestate.com', 1),
('zhangsan', '123456', '张三', '13811111111', 'zhangsan@qq.com', 0),
('lisi', '123456', '李四', '13822222222', 'lisi@qq.com', 0);

-- 插入房源测试数据
INSERT INTO `house` (`title`, `address`, `price`, `area`, `rooms`, `halls`, `bathrooms`, `floor`, `orientation`, `decoration`, `type`, `description`, `status`, `user_id`) VALUES
('精装修三室两厅 南北通透 拎包入住', '北京市朝阳区望京SOHO', 8500000.00, 120.5, 3, 2, 2, '15/28层', '南北', '精装修', '出售', '房屋位于望京核心地段，交通便利，周边配套设施完善，学区房，适合家庭居住。', 1, 1),
('温馨两居室 近地铁 交通便利', '北京市海淀区中关村', 6500.00, 85.0, 2, 1, 1, '8/18层', '朝南', '简装', '出租', '紧邻地铁站，步行5分钟即可到达，周边有大型超市、医院、学校等配套设施。', 1, 1),
('豪华别墅 花园洋房 独栋带院', '北京市顺义区中央别墅区', 25000000.00, 350.0, 5, 3, 4, '独栋', '南北', '豪华装修', '出售', '独栋别墅，带私家花园，环境优美，空气清新，适合高端人士居住。', 1, 2),
('单身公寓 精装全配 拎包入住', '上海市浦东新区陆家嘴', 4500.00, 45.0, 1, 1, 1, '22/35层', '朝东', '精装修', '出租', '高层视野开阔，可俯瞰黄浦江，适合单身白领居住。', 1, 2),
('学区房 重点小学对口 急售', '北京市西城区金融街', 12000000.00, 95.0, 2, 2, 1, '6/12层', '朝南', '中等装修', '出售', '对口重点小学，教育资源优质，房屋保养良好，诚心出售。', 1, 1);
