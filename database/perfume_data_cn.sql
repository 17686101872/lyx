-- Perfume System Database - Chinese Data
USE perfume;

-- Insert Note Category Data (Chinese)
INSERT INTO note_category (code, name, description, color, icon, sort_order) VALUES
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
('fougere', '馥奇调', '清新、草本、带有柑橘和木质气息的香气', '#2196F3', '🌿', 12)
ON DUPLICATE KEY UPDATE name = VALUES(name), description = VALUES(description);

-- Insert Perfume Concentration Data (Chinese)
INSERT INTO perfume_concentration (code, name, description, icon, concentration_rate, price_multiplier) VALUES
('parfum', '香水（Parfum）', '香料浓度一般在20%-30%之间，香味持久，适合在特殊场合使用', '💎', 25.00, 0.25),
('edp', '淡香水（EDP）', '香料浓度约为15%-20%，香味浓郁且持久，适合日常使用', '🌸', 17.50, 0.175),
('edt', '淡香精（EDT）', '香料浓度约为5%-15%，清新淡雅，适合夏季或日常办公环境', '🍃', 10.00, 0.15),
('edc', '古龙水（EDC）', '香料浓度一般在3%-5%之间，香味轻盈，适合随时喷洒', '🍊', 4.00, 0.05),
('fraiche', '香氛（Eau Fraiche）', '香料浓度低于3%，味道非常清淡，适合运动或休闲时使用', '💧', 2.00, 0.03)
ON DUPLICATE KEY UPDATE name = VALUES(name), description = VALUES(description);

-- Insert Bottle Style Data (Chinese)
INSERT INTO bottle_style (code, name, image_url, description, price) VALUES
('classic', '经典方形', '/bottle1.svg', '方正稳重，经典设计', 0.00),
('elegant', '优雅曲线', '/bottle2.svg', '流线型设计，优雅大方', 0.00),
('modern', '现代简约', '/bottle3.svg', '简洁现代，时尚感强', 0.00),
('luxury', '奢华钻石', '/bottle4.svg', '切割面设计，璀璨奢华', 0.00),
('minimal', '极简扁平', '/bottle5.svg', '扁平化设计，极简主义', 0.00),
('vintage', '复古风情', '/bottle6.svg', '复古造型，怀旧情怀', 0.00)
ON DUPLICATE KEY UPDATE name = VALUES(name), description = VALUES(description);

SELECT 'Data inserted successfully!' as result;
