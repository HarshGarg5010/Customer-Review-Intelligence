-- =========================================
-- Gen AI
-- ========================================= 

-- =========================================
--  Creating Evedence for Gen AI
-- =========================================

-- =========================================
--  1. Product Analysis
-- =========================================

SELECT
  p.product_name,
  SUM(o.quantity) AS units_sold,
  ROUND(AVG(r.rating), 2) AS avg_rating,
  SUM(CASE WHEN r.sentiment = 'Negative' THEN 1 ELSE 0 END) AS negative_reviews
FROM products p
JOIN orders o ON p.product_id = o.product_id
LEFT JOIN reviews r ON o.order_id = r.order_id
GROUP BY p.product_name
ORDER BY units_sold DESC;

-- =========================================
--  2. Retrived Review
-- =========================================
select 
	p.product_name,
	r.review_text
FROM products p
join orders o on p.product_id=o.product_id
join reviews r ON o.order_id = r.order_id;