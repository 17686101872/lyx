-- Perfume System Database
CREATE DATABASE IF NOT EXISTS perfume CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE perfume;

-- 1. User Table
CREATE TABLE IF NOT EXISTS perfume_user (
  id BIGINT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  user_account VARCHAR(256) NOT NULL UNIQUE,
  user_password VARCHAR(512) NOT NULL,
  user_name VARCHAR(256),
  user_avatar VARCHAR(1024),
  user_profile VARCHAR(512),
  email VARCHAR(256),
  phone VARCHAR(50),
  is_vip TINYINT NOT NULL DEFAULT 0,
  vip_type VARCHAR(50),
  vip_expire_time DATETIME,
  user_role VARCHAR(256) NOT NULL DEFAULT 'user',
  create_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  update_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  is_delete TINYINT NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 2. Note Category Table
CREATE TABLE IF NOT EXISTS note_category (
  id BIGINT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  code VARCHAR(50) NOT NULL UNIQUE,
  name VARCHAR(100) NOT NULL,
  description VARCHAR(500),
  color VARCHAR(20),
  icon VARCHAR(50),
  sort_order INT NOT NULL DEFAULT 0,
  create_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO note_category (code, name, description, color, icon, sort_order) VALUES
('floral', 'Floral', 'Fresh and elegant floral scents', '#FF6B9D', '🌸', 1),
('fruity', 'Fruity', 'Sweet and lively fruit scents', '#FFA500', '🍎', 2),
('gourmand', 'Gourmand', 'Warm and sweet culinary scents', '#D2B48C', '🍰', 3),
('citrus', 'Citrus', 'Fresh and bright citrus scents', '#FFD700', '🍊', 4),
('green', 'Green', 'Fresh natural green scents', '#4CAF50', '🌿', 5),
('aquatic', 'Aquatic', 'Fresh and pure water scents', '#03A9F4', '💧', 6),
('leather', 'Leather', 'Mature masculine leather scents', '#8B4513', '🐄', 7),
('woody', 'Woody', 'Warm and stable woody scents', '#795548', '🌲', 8),
('oriental', 'Oriental', 'Mysterious and warm oriental scents', '#E91E63', '🌼', 9),
('chypre', 'Chypre', 'Complex and elegant chypre scents', '#9C27B0', '🌹', 10),
('aromatic', 'Aromatic', 'Fresh herbal aromatic scents', '#3F51B5', '🌿', 11),
('fougere', 'Fougere', 'Fresh herbal fougere scents', '#2196F3', '🌿', 12);

-- 3. Perfume Note Table
CREATE TABLE IF NOT EXISTS perfume_note (
  id BIGINT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  category_code VARCHAR(50) NOT NULL,
  description VARCHAR(500),
  intensity VARCHAR(20) DEFAULT 'medium',
  note_layer VARCHAR(20),
  create_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  KEY idx_category_code (category_code),
  KEY idx_note_layer (note_layer)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 4. Perfume Concentration Table
CREATE TABLE IF NOT EXISTS perfume_concentration (
  id BIGINT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  code VARCHAR(50) NOT NULL UNIQUE,
  name VARCHAR(100) NOT NULL,
  description VARCHAR(500),
  icon VARCHAR(50),
  concentration_rate DECIMAL(5,2) NOT NULL,
  price_multiplier DECIMAL(5,2) NOT NULL,
  create_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO perfume_concentration (code, name, description, icon, concentration_rate, price_multiplier) VALUES
('parfum', 'Parfum', '20-30% concentration, long lasting', '💎', 25.00, 0.25),
('edp', 'Eau de Parfum', '15-20% concentration, rich and lasting', '🌸', 17.50, 0.175),
('edt', 'Eau de Toilette', '5-15% concentration, fresh and elegant', '🍃', 10.00, 0.15),
('edc', 'Eau de Cologne', '3-5% concentration, light and refreshing', '🍊', 4.00, 0.05),
('fraiche', 'Eau Fraiche', 'Below 3% concentration, very light', '💧', 2.00, 0.03);

-- 5. Bottle Style Table
CREATE TABLE IF NOT EXISTS bottle_style (
  id BIGINT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  code VARCHAR(50) NOT NULL UNIQUE,
  name VARCHAR(100) NOT NULL,
  image_url VARCHAR(500),
  description VARCHAR(500),
  price DECIMAL(10,2) NOT NULL DEFAULT 0.00,
  create_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO bottle_style (code, name, image_url, description, price) VALUES
('classic', 'Classic Square', '/bottle1.svg', 'Stable and classic design', 0.00),
('elegant', 'Elegant Curve', '/bottle2.svg', 'Streamlined and elegant', 0.00),
('modern', 'Modern Minimal', '/bottle3.svg', 'Simple and modern', 0.00),
('luxury', 'Luxury Diamond', '/bottle4.svg', 'Diamond cut, brilliant luxury', 0.00),
('minimal', 'Minimal Flat', '/bottle5.svg', 'Flat design, minimalism', 0.00),
('vintage', 'Vintage Style', '/bottle6.svg', 'Retro design, nostalgic', 0.00);

-- 6. Volume Spec Table
CREATE TABLE IF NOT EXISTS volume_spec (
  id BIGINT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  volume_ml INT NOT NULL UNIQUE,
  name VARCHAR(50) NOT NULL,
  price DECIMAL(10,2) NOT NULL,
  multiplier DECIMAL(5,2) NOT NULL,
  create_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO volume_spec (volume_ml, name, price, multiplier) VALUES
(5, '5ml', 5.00, 5.00),
(10, '10ml', 9.00, 9.00),
(30, '30ml', 24.00, 24.00),
(50, '50ml', 35.00, 35.00),
(100, '100ml', 60.00, 60.00);

-- 7. Greeting Card Style Table
CREATE TABLE IF NOT EXISTS greeting_card_style (
  id BIGINT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  code VARCHAR(50) NOT NULL UNIQUE,
  name VARCHAR(100) NOT NULL,
  image_url VARCHAR(500),
  price DECIMAL(10,2) NOT NULL,
  create_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO greeting_card_style (code, name, image_url, price) VALUES
('rectangle', 'Rectangle Card', '/rectangle_card.png', 5.00),
('heart', 'Heart Card', '/heart_card.png', 5.00),
('circle', 'Circle Card', '/circle_card.png', 5.00),
('special', 'Special Card', '/special_card.png', 10.00);

-- 8. Customized Perfume Table
CREATE TABLE IF NOT EXISTS customized_perfume (
  id BIGINT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  user_id BIGINT,
  name VARCHAR(200),
  concentration_code VARCHAR(50) NOT NULL,
  volume_ml INT NOT NULL,
  bottle_style_code VARCHAR(50) NOT NULL,
  top_notes VARCHAR(500),
  middle_notes VARCHAR(500),
  base_notes VARCHAR(500),
  total_price DECIMAL(10,2) NOT NULL,
  description VARCHAR(1000),
  create_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  update_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  KEY idx_user_id (user_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 9. Perfume Order Table
CREATE TABLE IF NOT EXISTS perfume_order (
  id BIGINT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  order_no VARCHAR(64) NOT NULL UNIQUE,
  user_id BIGINT NOT NULL,
  customized_perfume_id BIGINT,
  concentration_code VARCHAR(50) NOT NULL,
  concentration_name VARCHAR(100) NOT NULL,
  volume_ml INT NOT NULL,
  bottle_style_code VARCHAR(50) NOT NULL,
  bottle_style_name VARCHAR(100) NOT NULL,
  top_notes VARCHAR(500),
  middle_notes VARCHAR(500),
  base_notes VARCHAR(500),
  greeting_card_needed TINYINT NOT NULL DEFAULT 0,
  greeting_card_style_code VARCHAR(50),
  greeting_card_style_name VARCHAR(100),
  greeting_card_content VARCHAR(500),
  receiver_name VARCHAR(100) NOT NULL,
  receiver_phone VARCHAR(50) NOT NULL,
  receiver_address VARCHAR(500) NOT NULL,
  total_price DECIMAL(10,2) NOT NULL,
  base_price DECIMAL(10,2) NOT NULL,
  card_price DECIMAL(10,2) NOT NULL DEFAULT 0.00,
  shipping_fee DECIMAL(10,2) NOT NULL DEFAULT 0.00,
  order_status VARCHAR(50) NOT NULL DEFAULT 'pending',
  status_description VARCHAR(200),
  pay_time DATETIME,
  ship_time DATETIME,
  receive_time DATETIME,
  complete_time DATETIME,
  cancel_time DATETIME,
  cancel_reason VARCHAR(500),
  create_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  update_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  KEY idx_user_id (user_id),
  KEY idx_order_status (order_status),
  KEY idx_create_time (create_time)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 10. Order Status History Table
CREATE TABLE IF NOT EXISTS order_status_history (
  id BIGINT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  order_id BIGINT NOT NULL,
  from_status VARCHAR(50),
  to_status VARCHAR(50) NOT NULL,
  operator VARCHAR(100),
  remark VARCHAR(500),
  create_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  KEY idx_order_id (order_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 11. Review Table
CREATE TABLE IF NOT EXISTS review (
  id BIGINT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  order_id BIGINT NOT NULL,
  user_id BIGINT NOT NULL,
  user_name VARCHAR(100),
  user_avatar VARCHAR(500),
  rating INT NOT NULL,
  content TEXT NOT NULL,
  product_info VARCHAR(500),
  reply TEXT,
  reply_time DATETIME,
  create_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  update_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  KEY idx_order_id (order_id),
  KEY idx_user_id (user_id),
  KEY idx_create_time (create_time)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 12. VIP Package Table
CREATE TABLE IF NOT EXISTS vip_package (
  id BIGINT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  code VARCHAR(50) NOT NULL UNIQUE,
  name VARCHAR(100) NOT NULL,
  type VARCHAR(50) NOT NULL,
  price DECIMAL(10,2) NOT NULL,
  duration_days INT NOT NULL,
  description VARCHAR(500),
  benefits VARCHAR(1000),
  create_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO vip_package (code, name, type, price, duration_days, description, benefits) VALUES
('month', 'Monthly VIP', 'month', 29.90, 30, '30 days VIP membership', '["10% discount","Priority service","Free gift wrapping","Exclusive support"]'),
('year', 'Yearly VIP', 'year', 299.00, 365, '365 days VIP membership', '["12% discount","Priority service","Free gift wrapping","Exclusive support","Birthday礼包","Limited edition priority"]');

-- 13. VIP Order Table
CREATE TABLE IF NOT EXISTS vip_order (
  id BIGINT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  order_no VARCHAR(64) NOT NULL UNIQUE,
  user_id BIGINT NOT NULL,
  package_code VARCHAR(50) NOT NULL,
  package_name VARCHAR(100) NOT NULL,
  price DECIMAL(10,2) NOT NULL,
  pay_status VARCHAR(50) NOT NULL DEFAULT 'pending',
  pay_time DATETIME,
  start_time DATETIME,
  expire_time DATETIME,
  create_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  KEY idx_user_id (user_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 14. Shipping Address Table
CREATE TABLE IF NOT EXISTS shipping_address (
  id BIGINT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  user_id BIGINT NOT NULL,
  receiver_name VARCHAR(100) NOT NULL,
  phone VARCHAR(50) NOT NULL,
  province VARCHAR(50),
  city VARCHAR(50),
  district VARCHAR(50),
  address VARCHAR(500) NOT NULL,
  is_default TINYINT NOT NULL DEFAULT 0,
  create_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  update_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  KEY idx_user_id (user_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 15. Shopping Cart Table
CREATE TABLE IF NOT EXISTS shopping_cart (
  id BIGINT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  user_id BIGINT NOT NULL,
  concentration_code VARCHAR(50) NOT NULL,
  volume_ml INT NOT NULL,
  bottle_style_code VARCHAR(50) NOT NULL,
  top_notes VARCHAR(500),
  middle_notes VARCHAR(500),
  base_notes VARCHAR(500),
  greeting_card_needed TINYINT NOT NULL DEFAULT 0,
  greeting_card_style_code VARCHAR(50),
  greeting_card_content VARCHAR(500),
  estimated_price DECIMAL(10,2) NOT NULL,
  quantity INT NOT NULL DEFAULT 1,
  create_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  update_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  KEY idx_user_id (user_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

SHOW TABLES;
