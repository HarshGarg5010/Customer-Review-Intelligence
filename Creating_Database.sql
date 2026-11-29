-- =========================================
-- E-COMMERCE DATABASE PROJECT
-- =========================================

-- =========================================
-- 1. PRODUCTS TABLE
-- =========================================

CREATE TABLE products (
    product_id VARCHAR(20) PRIMARY KEY,
    product_name VARCHAR(150),
    category VARCHAR(80),
    unit_price DECIMAL(10,2)
);


-- =========================================
-- 2. ORDERS TABLE
-- =========================================

CREATE TABLE orders (
    order_id VARCHAR(20) PRIMARY KEY,
    product_id VARCHAR(20),
    order_date DATE,
    quantity INT,
    status VARCHAR(30),

    FOREIGN KEY (product_id)
    REFERENCES products(product_id)
);


-- =========================================
-- 3. REVIEWS TABLE
-- =========================================

CREATE  TABLE reviews (
    review_id VARCHAR(20) PRIMARY KEY,
    order_id VARCHAR(20),
    rating INT,
    review_text TEXT,
    sentiment VARCHAR(20),
	
    FOREIGN KEY (order_id)
    REFERENCES orders(order_id)
);
-- =================================================================
-- 4. After Importing Data into Products and orders table 
-- =================================================================

-- =================================================================
-- 5. Testing Data 
-- =================================================================

SELECT COUNT(*) FROM products;
SELECT COUNT(*) FROM orders;
SELECT * FROM products LIMIT 5;
SELECT * FROM orders LIMIT 5;



