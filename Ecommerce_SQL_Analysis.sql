/* ============================================================================
   E-COMMERCE DATA ANALYSIS
   SQL Business Analysis Queries
   Database: PostgreSQL
   ============================================================================ */


/* ---------------------------------------------------------------------------
   01. MONTHLY ORDER COUNT
   Business Question: How many orders were placed each month?
   --------------------------------------------------------------------------- */
SELECT
    DATE_TRUNC('month', order_date)::DATE AS month,
    COUNT(order_id) AS total_orders
FROM orders
GROUP BY DATE_TRUNC('month', order_date)
ORDER BY month;


/* ---------------------------------------------------------------------------
   02. UNITS SOLD BY CATEGORY
   Business Question: Which product categories sell the most units?
   --------------------------------------------------------------------------- */
SELECT
    p.category,
    SUM(o.quantity) AS total_units_sold
FROM products AS p
INNER JOIN orders AS o
    ON p.product_id = o.product_id
GROUP BY p.category
ORDER BY total_units_sold DESC;


/* ---------------------------------------------------------------------------
   03. OVERALL RETURN RATE
   Business Question: What percentage of orders were returned?
   --------------------------------------------------------------------------- */
SELECT
    COUNT(*) AS total_orders,
    COUNT(*) FILTER (
        WHERE LOWER(status) = 'returned'
    ) AS returned_orders,
    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE LOWER(status) = 'returned'
        ) / NULLIF(COUNT(*), 0),
        2
    ) AS return_rate_percentage
FROM orders;


/* ---------------------------------------------------------------------------
   04. PRODUCTS WITH AVERAGE RATING BELOW 3
   Business Question: Which products have an average customer rating below 3?
   --------------------------------------------------------------------------- */
SELECT
    p.product_id,
    p.product_name,
    p.category,
    ROUND(AVG(r.rating), 2) AS average_rating,
    COUNT(r.review_id) AS total_reviews
FROM products AS p
LEFT JOIN orders AS o
    ON p.product_id = o.product_id
LEFT JOIN reviews AS r
    ON o.order_id = r.order_id
GROUP BY
    p.product_id,
    p.product_name,
    p.category
HAVING AVG(r.rating) < 3
ORDER BY average_rating ASC;


/* ---------------------------------------------------------------------------
   05. HIGH-SELLING PRODUCTS WITH LOW RATINGS
   Business Question: Which best-selling products also have low-rated reviews?
   Method:
     - Select the top 10 products by units sold.
     - Treat ratings <= 2 as low-rating review proxies (not text sentiment).
   --------------------------------------------------------------------------- */
WITH product_sales AS (
    SELECT
        p.product_id,
        p.product_name,
        p.category,
        SUM(o.quantity) AS total_units_sold
    FROM products AS p
    INNER JOIN orders AS o
        ON p.product_id = o.product_id
    GROUP BY
        p.product_id,
        p.product_name,
        p.category
),
product_reviews AS (
    SELECT
        o.product_id,
        COUNT(r.review_id) AS total_reviews,
        COUNT(r.review_id) FILTER (
            WHERE r.rating <= 2
        ) AS low_rating_reviews,
        ROUND(AVG(r.rating), 2) AS average_rating
    FROM orders AS o
    LEFT JOIN reviews AS r
        ON o.order_id = r.order_id
    GROUP BY o.product_id
),
top_products AS (
    SELECT
        product_id,
        product_name,
        category,
        total_units_sold
    FROM product_sales
    ORDER BY total_units_sold DESC
    LIMIT 10
)
SELECT
    tp.product_id,
    tp.product_name,
    tp.category,
    tp.total_units_sold,
    COALESCE(pr.total_reviews, 0) AS total_reviews,
    COALESCE(pr.low_rating_reviews, 0) AS low_rating_reviews,
    pr.average_rating
FROM top_products AS tp
LEFT JOIN product_reviews AS pr
    ON tp.product_id = pr.product_id
ORDER BY
    low_rating_reviews DESC,
    total_units_sold DESC;


/* ---------------------------------------------------------------------------
   06. RATINGS BY DELIVERED VS. RETURNED STATUS
   Business Question: How do average ratings compare by order status?
   --------------------------------------------------------------------------- */
SELECT
    o.status,
    COUNT(r.review_id) AS total_reviews,
    ROUND(AVG(r.rating), 2) AS average_rating
FROM orders AS o
INNER JOIN reviews AS r
    ON o.order_id = r.order_id
WHERE LOWER(o.status) IN ('delivered', 'returned')
GROUP BY o.status
ORDER BY average_rating DESC;


/* ---------------------------------------------------------------------------
   07. PRODUCT SENTIMENT ANALYSIS
   Business Question: What is the dominant customer sentiment for each product?
   Method: Count positive, negative, and neutral reviews per product, then
           identify the sentiment with the highest count.
   Note: Ties fall through to 'Neutral' in this CASE expression.
   --------------------------------------------------------------------------- */
WITH product_analysis AS (
    SELECT
        p.product_name,
        SUM(CASE
            WHEN r.sentiment = 'Negative' THEN 1
            ELSE 0
        END) AS negative_reviews,
        SUM(CASE
            WHEN r.sentiment = 'Positive' THEN 1
            ELSE 0
        END) AS positive_reviews,
        SUM(CASE
            WHEN r.sentiment = 'Neutral' THEN 1
            ELSE 0
        END) AS neutral_reviews
    FROM reviews AS r
    INNER JOIN orders AS o
        ON r.order_id = o.order_id
    INNER JOIN products AS p
        ON o.product_id = p.product_id
    GROUP BY p.product_name
)
SELECT
    product_name,
    negative_reviews,
    positive_reviews,
    neutral_reviews,
    CASE
        WHEN negative_reviews > positive_reviews
         AND negative_reviews > neutral_reviews
            THEN 'Negative'
        WHEN positive_reviews > negative_reviews
         AND positive_reviews > neutral_reviews
            THEN 'Positive'
        ELSE 'Neutral'
    END AS dominant_sentiment
FROM product_analysis
ORDER BY product_name;
