-- ================================================
-- 香水定制系统数据库设计
-- 数据库名称：perfume
-- 创建时间：2026-05-05
-- ================================================

-- 创建数据库
CREATE DATABASE IF NOT EXISTS perfume CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE perfume;

-- ================================================
-- 1. 用户表（基于后端已有user表结构扩展）
-- ================================================
CREATE TABLE IF NOT EXISTS `perfume_user` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `user_account` varchar(256) NOT NULL COMMENT '账号',
  `user_password` varchar(512) NOT NULL COMMENT '密码',
  `user_name` varchar(256) DEFAULT NULL COMMENT '用户昵称',
  `user_avatar` varchar(1024) DEFAULT NULL COMMENT '用户头像URL',
  `user_profile` varchar(512) DEFAULT NULL COMMENT '用户简介',
  `email` varchar(256) DEFAULT NULL COMMENT '邮箱',
  `phone` varchar(50) DEFAULT NULL COMMENT '手机号',
  `is_vip` tinyint NOT NULL DEFAULT '0' COMMENT '是否为VIP：0-否，1-是',
  `vip_type` varchar(50) DEFAULT NULL COMMENT 'VIP类型：month-月卡，year-年卡',
  `vip_expire_time` datetime DEFAULT NULL COMMENT 'VIP过期时间',
  `user_role` varchar(256) NOT NULL DEFAULT 'user' COMMENT '用户角色：user/admin/ban',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `is_delete` tinyint NOT NULL DEFAULT '0' COMMENT '是否删除：0-否，1-是',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_user_account` (`userAccount`),
  KEY `idx_is_vip` (`is_vip`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户表';

-- ================================================
-- 2. 香调分类表
-- ================================================
CREATE TABLE IF NOT EXISTS `note_category` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '香调ID',
  `code` varchar(50) NOT NULL COMMENT '香调代码（如：floral, citrus）',
  `name` varchar(100) NOT NULL COMMENT '香调名称（如：花香调、柑橘调）',
  `description` varchar(500) DEFAULT NULL COMMENT '香调描述',
  `color` varchar(20) DEFAULT NULL COMMENT '代表颜色',
  `icon` varchar(50) DEFAULT NULL COMMENT '图标emoji',
  `sort_order` int NOT NULL DEFAULT '0' COMMENT '排序顺序',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_code` (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='香调分类表';

-- 初始化12种香调数据
INSERT INTO `note_category` (`code`, `name`, `description`, `color`, `icon`, `sort_order`) VALUES
('floral', '花香调', '以各种花卉为主要成分，清新、优雅、浪漫的香气', '#FF6B9D', '🌸', 1),
('fruity', '果香调', '以各种水果为主要成分，甜美、活泼、充满青春活力', '#FFA500', '🍎', 2),
('gourmand', '美食调', '以美食为主要成分，温暖、甜美的香气', '#D2B48C', '🍰', 3),
('citrus', '柑橘调', '以柑橘类水果为主要成分，清新、明快、充满活力', '#FFD700', '🍊', 4),
('green', '绿叶调', '清新自然的植物绿叶香气，带来活力和生机感', '#4CAF50', '🌿', 5),
('aquatic', '水生调', '清新、纯净、通透的水感香气，仿佛置身于海洋', '#03A9F4', '💧', 6),
('leather', '皮革调', '成熟、阳刚、具有男子气概的皮革香气', '#8B4513', '🐄', 7),
('woody', '木质调', '温暖、稳重、持久的木质香气，展现成熟魅力', '#795548', '🌲', 8),
('oriental', '东方调', '神秘、浓郁、温暖的香气，具有异国情调', '#E91E63', '🌼', 9),
('chypre', '西普调', '复杂、优雅、带有苔藓和橡树苔气息的香气', '#9C27B0', '🌹', 10),
('aromatic', '芳香调', '清新、草本、带有薄荷或香草气息的香气', '#3F51B5', '🌿', 11),
('fougere', '馥奇调', '清新、草本、带有柑橘和木质气息的香气', '#2196F3', '🌿', 12);

-- ================================================
-- 3. 香料表
-- ================================================
CREATE TABLE IF NOT EXISTS `perfume_note` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '香料ID',
  `name` varchar(100) NOT NULL COMMENT '香料名称',
  `category_code` varchar(50) NOT NULL COMMENT '所属香调代码',
  `description` varchar(500) DEFAULT NULL COMMENT '香料描述',
  `intensity` varchar(20) DEFAULT 'medium' COMMENT '香气强度：light/midium/strong',
  `note_layer` varchar(20) DEFAULT NULL COMMENT '适合的香调层：top/middle/base',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`),
  KEY `idx_category_code` (`category_code`),
  KEY `idx_note_layer` (`noteLayer`),
  CONSTRAINT `fk_note_category` FOREIGN KEY (`category_code`) REFERENCES `note_category` (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='香料表';

-- 初始化香料数据
INSERT INTO `perfume_note` (`name`, `category_code`, `description`, `intensity`, `note_layer`) VALUES
-- 花香调
('茉莉', 'floral', '清新甜美的花香', 'medium', 'middle'),
('铃兰', 'floral', '优雅清新的山谷百合香', 'light', 'middle'),
('洋甘菊', 'floral', '柔和草本花香', 'light', 'top'),
('天竺葵', 'floral', '玫瑰般的绿色花香', 'medium', 'middle'),
('鸢尾', 'floral', '粉末感的优雅花香', 'light', 'base'),
('紫罗兰', 'floral', '温柔浪漫的甜香', 'light', 'middle'),
('紫丁香', 'floral', '清新的春天花香', 'light', 'middle'),
('晚香玉', 'floral', '浓郁性感的夜间花香', 'strong', 'middle'),
('小苍兰', 'floral', '清新果感的花香', 'light', 'top'),
('玫瑰', 'floral', '经典浪漫的玫瑰香', 'medium', 'middle'),
('百合', 'floral', '优雅大气的花香', 'medium', 'middle'),
('牡丹', 'floral', '华丽雍容的花香', 'medium', 'middle'),

-- 果香调
('桃子', 'fruity', '甜美多汁的果香', 'light', 'top'),
('梨', 'fruity', '清脆爽口的果香', 'light', 'top'),
('苹果', 'fruity', '清爽清脆的果香', 'light', 'top'),
('菠萝', 'fruity', '热带酸甜的果香', 'medium', 'top'),
('芒果', 'fruity', '浓郁成熟的热带果香', 'medium', 'middle'),
('百香果', 'fruity', '酸甜浓郁的热带果香', 'medium', 'top'),
('蓝莓', 'fruity', '清甜浆果香', 'light', 'top'),
('树莓', 'fruity', '酸甜清新的浆果香', 'light', 'top'),
('黑加仑', 'fruity', '浓郁黑醋栗果香', 'medium', 'middle'),

-- 美食调
('焦糖', 'gourmand', '甜蜜温暖的焦糖香', 'medium', 'base'),
('巧克力', 'gourmand', '浓郁丝滑的巧克力香', 'medium', 'base'),
('香草', 'gourmand', '温暖甜美的香草香', 'medium', 'base'),
('蜂蜜', 'gourmand', '甜蜜温润的蜂蜜香', 'medium', 'middle'),
('咖啡', 'gourmand', '浓郁苦涩的咖啡香', 'medium', 'base'),

-- 柑橘调
('柠檬', 'citrus', '清爽酸涩的柠檬香', 'light', 'top'),
('香柠檬', 'citrus', '清新甜美的意大利柑橘', 'light', 'top'),
('橙子', 'citrus', '阳光灿烂的橙香', 'light', 'top'),
('橘子', 'citrus', '甜蜜清新的橘香', 'light', 'top'),
('葡萄柚', 'citrus', '清爽微苦的西柚香', 'light', 'top'),
('橙花油', 'citrus', '优雅清新的橙花', 'light', 'top'),
('苦橙叶', 'citrus', '苦涩清新的绿叶柑橘', 'medium', 'top'),
('柠檬马鞭草', 'citrus', '清爽草本柑橘香', 'light', 'top'),

-- 绿叶调
('迷迭香', 'green', '清新草本的迷迭香', 'medium', 'top'),
('薄荷', 'green', '清凉提神的薄荷香', 'light', 'top'),
('百里香', 'green', '温暖草本的百里香', 'medium', 'middle'),
('白松香', 'green', '清新树脂的绿色香', 'medium', 'top'),
('紫罗兰叶', 'green', '新鲜清脆的绿叶香', 'light', 'top'),
('叶醇', 'green', '新鲜绿叶的清香', 'light', 'top'),
('女贞醛', 'green', '清新柑橘绿叶香', 'medium', 'top'),

-- 水生调
('模拟海风', 'aquatic', '清新咸涩的海洋气息', 'light', 'top'),
('模拟水', 'aquatic', '纯净清澈的水感', 'light', 'top'),
('模拟空气', 'aquatic', '清新通透的空气感', 'light', 'top'),

-- 皮革调
('烟草味', 'leather', '温暖浓郁的烟草香', 'strong', 'base'),
('烟熏感', 'leather', '神秘深邃的烟熏香', 'medium', 'base'),
('土壤气息', 'leather', '厚重泥土的芬芳', 'medium', 'base'),
('海狸香', 'leather', '温暖动物香的皮革感', 'strong', 'base'),
('金合欢', 'leather', '甜蜜温润的花香皮革', 'medium', 'middle'),
('苏合香', 'leather', '温暖树脂的香料香', 'medium', 'base'),
('劳丹脂', 'leather', '温暖苔藓的龙涎香', 'medium', 'base'),

-- 木质调
('雪松', 'woody', '干燥温暖的木质香', 'medium', 'base'),
('橡木', 'woody', '温暖浓郁的橡木香', 'medium', 'base'),
('松木', 'woody', '清新森林的松木香', 'medium', 'base'),
('沉香', 'woody', '珍贵稀有的沉香木', 'strong', 'base'),
('檀香', 'woody', '温暖奶油般的檀香', 'medium', 'base'),
('香根草', 'woody', '温暖泥土的木质香', 'medium', 'base'),
('广藿香', 'woody', '浓郁苦涩的东方木质', 'medium', 'base'),

-- 东方调
('香草', 'oriental', '温暖甜美的香草', 'medium', 'base'),
('琥珀', 'oriental', '温暖树脂的琥珀香', 'medium', 'base'),
('树脂', 'oriental', '浓郁神秘的树脂香', 'strong', 'base'),
('动物香', 'oriental', '温暖撩人的麝香', 'strong', 'base'),
('肉桂', 'oriental', '温暖辛辣的肉桂香', 'medium', 'middle'),
('丁香', 'oriental', '温暖辛辣的丁香香', 'medium', 'middle'),

-- 西普调
('香柠檬', 'chypre', '清新柑橘的西普基础', 'light', 'top'),
('橡木苔', 'chypre', '潮湿苔藓的西普核心', 'medium', 'base'),

-- 芳香调
('鼠尾草', 'aromatic', '清新草本的鼠尾草', 'light', 'top'),
('迷迭香', 'aromatic', '清新草本的迷迭香', 'medium', 'top'),
('牛至', 'aromatic', '温暖辛辣的草本香', 'medium', 'middle'),
('罗勒', 'aromatic', '清新绿叶的罗勒香', 'light', 'top'),
('薰衣草', 'aromatic', '经典清新的薰衣草', 'medium', 'top'),

-- 馥奇调
('香豆素', 'fougere', '温暖甜美的甘草香', 'medium', 'base');

-- ================================================
-- 4. 香水浓度类型表
-- ================================================
CREATE TABLE IF NOT EXISTS `perfume_concentration` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '浓度ID',
  `code` varchar(50) NOT NULL COMMENT '浓度代码',
  `name` varchar(100) NOT NULL COMMENT '浓度名称',
  `description` varchar(500) DEFAULT NULL COMMENT '浓度描述',
  `icon` varchar(50) DEFAULT NULL COMMENT '图标emoji',
  `concentration_rate` decimal(5,2) NOT NULL COMMENT '浓度比例（百分比）',
  `price_multiplier` decimal(5,2) NOT NULL COMMENT '价格乘数',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_code` (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='香水浓度类型表';

-- 初始化浓度数据
INSERT INTO `perfume_concentration` (`code`, `name`, `description`, `icon`, `concentration_rate`, `price_multiplier`) VALUES
('parfum', '香水（Parfum）', '香料浓度一般在20%-30%之间，香味持久，适合在特殊场合使用', '💎', 25.00, 0.25),
('edp', '淡香水（Eau de Parfum, EDP）', '香料浓度约为15%-20%，香味浓郁且持久，适合日常使用', '🌸', 17.50, 0.175),
('edt', '淡香精（Eau de Toilette, EDT）', '香料浓度约为5%-15%，清新淡雅，适合夏季或日常办公环境', '🍃', 10.00, 0.15),
('edc', '古龙水（Eau de Cologne, EDC）', '香料浓度一般在3%-5%之间，香味轻盈，适合随时喷洒', '🍊', 4.00, 0.05),
('fraiche', '香氛（Eau Fraiche）', '香料浓度低于3%，味道非常清淡，适合运动或休闲时使用', '💧', 2.00, 0.03);

-- ================================================
-- 5. 香水瓶样式表
-- ================================================
CREATE TABLE IF NOT EXISTS `bottle_style` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '瓶型ID',
  `code` varchar(50) NOT NULL COMMENT '瓶型代码',
  `name` varchar(100) NOT NULL COMMENT '瓶型名称',
  `image_url` varchar(500) DEFAULT NULL COMMENT '瓶型图片URL',
  `description` varchar(500) DEFAULT NULL COMMENT '瓶型描述',
  `price` decimal(10,2) NOT NULL DEFAULT '0.00' COMMENT '瓶型价格',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_code` (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='香水瓶样式表';

-- 初始化瓶型数据
INSERT INTO `bottle_style` (`code`, `name`, `image_url`, `description`, `price`) VALUES
('classic', '经典方形', '/bottle1.svg', '方正稳重，经典设计', 0.00),
('elegant', '优雅曲线', '/bottle2.svg', '流线型设计，优雅大方', 0.00),
('modern', '现代简约', '/bottle3.svg', '简洁现代，时尚感强', 0.00),
('luxury', '奢华钻石', '/bottle4.svg', '切割面设计，璀璨奢华', 0.00),
('minimal', '极简扁平', '/bottle5.svg', '扁平化设计，极简主义', 0.00),
('vintage', '复古风情', '/bottle6.svg', '复古造型，怀旧情怀', 0.00);

-- ================================================
-- 6. 容量规格表
-- ================================================
CREATE TABLE IF NOT EXISTS `volume_spec` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '容量ID',
  `volume_ml` int NOT NULL COMMENT '容量（毫升）',
  `name` varchar(50) NOT NULL COMMENT '容量名称（如：5ml）',
  `price` decimal(10,2) NOT NULL COMMENT '基础价格',
  `multiplier` decimal(5,2) NOT NULL COMMENT '价格乘数',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_volume_ml` (`volumeMl`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='容量规格表';

-- 初始化容量数据
INSERT INTO `volume_spec` (`volume_ml`, `name`, `price`, `multiplier`) VALUES
(5, '5ml', 5.00, 5.00),
(10, '10ml', 9.00, 9.00),
(30, '30ml', 24.00, 24.00),
(50, '50ml', 35.00, 35.00),
(100, '100ml', 60.00, 60.00);

-- ================================================
-- 7. 贺卡样式表
-- ================================================
CREATE TABLE IF NOT EXISTS `greeting_card_style` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '贺卡样式ID',
  `code` varchar(50) NOT NULL COMMENT '贺卡样式代码',
  `name` varchar(100) NOT NULL COMMENT '贺卡样式名称',
  `image_url` varchar(500) DEFAULT NULL COMMENT '贺卡图片URL',
  `price` decimal(10,2) NOT NULL COMMENT '贺卡价格',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_code` (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='贺卡样式表';

-- 初始化贺卡样式数据
INSERT INTO `greeting_card_style` (`code`, `name`, `image_url`, `price`) VALUES
('rectangle', '矩形贺卡', '/矩形贺卡.png', 5.00),
('heart', '心形贺卡', '/心形贺卡.png', 5.00),
('circle', '圆形贺卡', '/圆形贺卡.png', 5.00),
('special', '特色贺卡', '/高级贺卡.png', 10.00);

-- ================================================
-- 8. 定制香水配置表（存储用户定制的香料组合）
-- ================================================
CREATE TABLE IF NOT EXISTS `customized_perfume` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '配置ID',
  `user_id` bigint DEFAULT NULL COMMENT '用户ID（可为空，游客配置）',
  `name` varchar(200) DEFAULT NULL COMMENT '配置名称',
  `concentration_code` varchar(50) NOT NULL COMMENT '浓度代码',
  `volume_ml` int NOT NULL COMMENT '容量（毫升）',
  `bottle_style_code` varchar(50) NOT NULL COMMENT '瓶型代码',
  `top_notes` varchar(500) DEFAULT NULL COMMENT '前调香料列表（JSON数组）',
  `middle_notes` varchar(500) DEFAULT NULL COMMENT '中调香料列表（JSON数组）',
  `base_notes` varchar(500) DEFAULT NULL COMMENT '后调香料列表（JSON数组）',
  `total_price` decimal(10,2) NOT NULL COMMENT '总价',
  `description` varchar(1000) DEFAULT NULL COMMENT '配置描述',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_user_id` (`user_id`),
  CONSTRAINT `fk_customized_concentration` FOREIGN KEY (`concentration_code`) REFERENCES `perfume_concentration` (`code`),
  CONSTRAINT `fk_customized_bottle` FOREIGN KEY (`bottle_style_code`) REFERENCES `bottle_style` (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='定制香水配置表';

-- ================================================
-- 9. 订单表
-- ================================================
CREATE TABLE IF NOT EXISTS `perfume_order` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '订单ID',
  `order_no` varchar(64) NOT NULL COMMENT '订单编号',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `customized_perfume_id` bigint DEFAULT NULL COMMENT '定制香水配置ID',
  `concentration_code` varchar(50) NOT NULL COMMENT '浓度代码',
  `concentration_name` varchar(100) NOT NULL COMMENT '浓度名称',
  `volume_ml` int NOT NULL COMMENT '容量（毫升）',
  `bottle_style_code` varchar(50) NOT NULL COMMENT '瓶型代码',
  `bottle_style_name` varchar(100) NOT NULL COMMENT '瓶型名称',
  `top_notes` varchar(500) DEFAULT NULL COMMENT '前调香料',
  `middle_notes` varchar(500) DEFAULT NULL COMMENT '中调香料',
  `base_notes` varchar(500) DEFAULT NULL COMMENT '后调香料',
  `greeting_card_needed` tinyint NOT NULL DEFAULT '0' COMMENT '是否需要贺卡：0-否，1-是',
  `greeting_card_style_code` varchar(50) DEFAULT NULL COMMENT '贺卡样式代码',
  `greeting_card_style_name` varchar(100) DEFAULT NULL COMMENT '贺卡样式名称',
  `greeting_card_content` varchar(500) DEFAULT NULL COMMENT '贺卡内容',
  `receiver_name` varchar(100) NOT NULL COMMENT '收货人姓名',
  `receiver_phone` varchar(50) NOT NULL COMMENT '收货人电话',
  `receiver_address` varchar(500) NOT NULL COMMENT '收货地址',
  `total_price` decimal(10,2) NOT NULL COMMENT '订单总价',
  `base_price` decimal(10,2) NOT NULL COMMENT '基础价格',
  `card_price` decimal(10,2) NOT NULL DEFAULT '0.00' COMMENT '贺卡价格',
  `shipping_fee` decimal(10,2) NOT NULL DEFAULT '0.00' COMMENT '运费',
  `order_status` varchar(50) NOT NULL DEFAULT 'pending' COMMENT '订单状态',
  `status_description` varchar(200) DEFAULT NULL COMMENT '状态描述',
  `pay_time` datetime DEFAULT NULL COMMENT '支付时间',
  `ship_time` datetime DEFAULT NULL COMMENT '发货时间',
  `receive_time` datetime DEFAULT NULL COMMENT '收货时间',
  `complete_time` datetime DEFAULT NULL COMMENT '完成时间',
  `cancel_time` datetime DEFAULT NULL COMMENT '取消时间',
  `cancel_reason` varchar(500) DEFAULT NULL COMMENT '取消原因',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_order_no` (`order_no`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_order_status` (`order_status`),
  KEY `idx_create_time` (`create_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='订单表';

-- 订单状态说明
-- pending: 待接单
-- preparing: 待调香
-- pending_ship: 待发货
-- shipping: 待收货
-- pending_review: 待评价
-- completed: 已完成
-- cancelled: 已取消

-- ================================================
-- 10. 订单状态历史表
-- ================================================
CREATE TABLE IF NOT EXISTS `order_status_history` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '历史ID',
  `order_id` bigint NOT NULL COMMENT '订单ID',
  `from_status` varchar(50) DEFAULT NULL COMMENT '原状态',
  `to_status` varchar(50) NOT NULL COMMENT '新状态',
  `operator` varchar(100) DEFAULT NULL COMMENT '操作人',
  `remark` varchar(500) DEFAULT NULL COMMENT '备注',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`),
  KEY `idx_order_id` (`order_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='订单状态历史表';

-- ================================================
-- 11. 用户评价表
-- ================================================
CREATE TABLE IF NOT EXISTS `review` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '评价ID',
  `order_id` bigint NOT NULL COMMENT '订单ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `user_name` varchar(100) DEFAULT NULL COMMENT '用户昵称',
  `user_avatar` varchar(500) DEFAULT NULL COMMENT '用户头像',
  `rating` int NOT NULL COMMENT '评分（1-5）',
  `content` text NOT NULL COMMENT '评价内容',
  `product_info` varchar(500) DEFAULT NULL COMMENT '评价的产品信息',
  `reply` text DEFAULT NULL COMMENT '商家回复',
  `reply_time` datetime DEFAULT NULL COMMENT '回复时间',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_order_id` (`order_id`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_create_time` (`create_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户评价表';

-- ================================================
-- 12. VIP会员套餐表
-- ================================================
CREATE TABLE IF NOT EXISTS `vip_package` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '套餐ID',
  `code` varchar(50) NOT NULL COMMENT '套餐代码',
  `name` varchar(100) NOT NULL COMMENT '套餐名称',
  `type` varchar(50) NOT NULL COMMENT '套餐类型：month-月卡，year-年卡',
  `price` decimal(10,2) NOT NULL COMMENT '价格',
  `duration_days` int NOT NULL COMMENT '有效期（天）',
  `description` varchar(500) DEFAULT NULL COMMENT '套餐描述',
  `benefits` varchar(1000) DEFAULT NULL COMMENT '会员权益（JSON数组）',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_code` (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='VIP会员套餐表';

-- 初始化VIP套餐数据
INSERT INTO `vip_package` (`code`, `name`, `type`, `price`, `duration_days`, `description`, `benefits`) VALUES
('month', '月度会员', 'month', 29.90, 30, '开通即享30天尊贵会员权益', '["专属会员折扣9折","优先调香服务","免费礼品包装","专属客服通道"]'),
('year', '年度会员', 'year', 299.00, 365, '开通即享365天尊贵会员权益', '["全年专属折扣8.8折","优先调香服务","免费礼品包装","专属客服通道","生日特惠礼包","限量版香水优先购买权"]');

-- ================================================
-- 13. VIP订单表
-- ================================================
CREATE TABLE IF NOT EXISTS `vip_order` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '订单ID',
  `order_no` varchar(64) NOT NULL COMMENT '订单编号',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `package_code` varchar(50) NOT NULL COMMENT '套餐代码',
  `package_name` varchar(100) NOT NULL COMMENT '套餐名称',
  `price` decimal(10,2) NOT NULL COMMENT '支付金额',
  `pay_status` varchar(50) NOT NULL DEFAULT 'pending' COMMENT '支付状态',
  `pay_time` datetime DEFAULT NULL COMMENT '支付时间',
  `start_time` datetime DEFAULT NULL COMMENT '生效时间',
  `expire_time` datetime DEFAULT NULL COMMENT '过期时间',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_order_no` (`order_no`),
  KEY `idx_user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='VIP订单表';

-- ================================================
-- 14. 收货地址表
-- ================================================
CREATE TABLE IF NOT EXISTS `shipping_address` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '地址ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `receiver_name` varchar(100) NOT NULL COMMENT '收货人姓名',
  `phone` varchar(50) NOT NULL COMMENT '联系电话',
  `province` varchar(50) DEFAULT NULL COMMENT '省份',
  `city` varchar(50) DEFAULT NULL COMMENT '城市',
  `district` varchar(50) DEFAULT NULL COMMENT '区县',
  `address` varchar(500) NOT NULL COMMENT '详细地址',
  `is_default` tinyint NOT NULL DEFAULT '0' COMMENT '是否默认地址：0-否，1-是',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='收货地址表';

-- ================================================
-- 15. 购物车表
-- ================================================
CREATE TABLE IF NOT EXISTS `shopping_cart` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '购物车ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `concentration_code` varchar(50) NOT NULL COMMENT '浓度代码',
  `volume_ml` int NOT NULL COMMENT '容量（毫升）',
  `bottle_style_code` varchar(50) NOT NULL COMMENT '瓶型代码',
  `top_notes` varchar(500) DEFAULT NULL COMMENT '前调香料',
  `middle_notes` varchar(500) DEFAULT NULL COMMENT '中调香料',
  `base_notes` varchar(500) DEFAULT NULL COMMENT '后调香料',
  `greeting_card_needed` tinyint NOT NULL DEFAULT '0' COMMENT '是否需要贺卡',
  `greeting_card_style_code` varchar(50) DEFAULT NULL COMMENT '贺卡样式代码',
  `greeting_card_content` varchar(500) DEFAULT NULL COMMENT '贺卡内容',
  `estimated_price` decimal(10,2) NOT NULL COMMENT '预估价格',
  `quantity` int NOT NULL DEFAULT '1' COMMENT '数量',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='购物车表';

-- ================================================
-- 显示所有表
-- ================================================
SHOW TABLES;
