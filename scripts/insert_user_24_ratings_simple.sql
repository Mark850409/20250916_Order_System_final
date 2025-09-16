-- 簡化版本：為 user=24 插入評分資料
-- 這個版本避免了 MySQL 的限制，使用固定的 place_id

-- 首先檢查現有的 place_id
SELECT DISTINCT place_id, restaurant_name FROM ratings LIMIT 10;

-- 方法 1：使用固定的 place_id（需要先手動查詢實際的 place_id）
-- 請先執行上面的 SELECT 語句，然後將下面的 'YOUR_ACTUAL_PLACE_ID' 替換為實際的 place_id

INSERT INTO ratings (
    place_id, 
    restaurant_name, 
    user, 
    rating, 
    text, 
    english_texts, 
    time, 
    positive_prob, 
    negative_prob, 
    composite_score, 
    confidence, 
    keywords_scores, 
    sentiment, 
    hash
) VALUES 
-- 評分 1 - 請替換為實際的 place_id
('ChIJC8EevbSrQjQRuXBROTgppw8', 'COMEBUY(台北北醫店)', '24', 4.5, '這家餐廳的菜色很豐富，服務也很棒！', 'The food variety is great and the service is excellent!', '2024-01-15 12:30:00', 0.85, 0.15, 0.85, 0.90, 0.80, 'positive', MD5('這家餐廳的菜色很豐富，服務也很棒！')),

-- 評分 2 - 請替換為實際的 place_id
('ChIJHZG4UXerQjQRR-CEpntfkaE', '五桐號 WooTEA(台北吳興店)', '24', 4.2, '環境舒適，價格合理', 'Comfortable environment with reasonable prices', '2024-01-16 18:45:00', 0.78, 0.22, 0.78, 0.85, 0.75, 'positive', MD5('環境舒適，價格合理')),

-- 評分 3 - 請替換為實際的 place_id
('ChIJMZDc5UWrQjQRI_5Gd6QjiFc', '珍煮丹(台北北醫店)', '24', 3.8, '味道還可以，但服務有待改善', 'The taste is okay but the service needs improvement', '2024-01-17 19:20:00', 0.65, 0.35, 0.65, 0.75, 0.70, 'neutral', MD5('味道還可以，但服務有待改善')),

-- 評分 4 - 請替換為實際的 place_id
('ChIJS0jJ3LSrQjQRlKWNAlVqW7A', 'CoCo都可(台北吳興店)', '24', 4.8, '非常推薦！食物新鮮，服務專業', 'Highly recommended! Fresh food and professional service', '2024-01-18 13:15:00', 0.92, 0.08, 0.92, 0.95, 0.88, 'positive', MD5('非常推薦！食物新鮮，服務專業')),

-- 評分 5 - 請替換為實際的 place_id
('ChIJHVhc8AmrQjQRF5kjfCQTvqs', '先喝道(台北101店)', '24', 4.0, '整體不錯，會再光顧', 'Overall good, will visit again', '2024-01-19 20:00:00', 0.72, 0.28, 0.72, 0.80, 0.73, 'positive', MD5('整體不錯，會再光顧'));

-- 驗證插入結果
SELECT 
    user, 
    restaurant_name, 
    rating, 
    composite_score,
    sentiment
FROM ratings 
WHERE user = '24' 
ORDER BY id DESC;
