CREATE DATABASE IF NOT EXISTS canteen_db;
USE canteen_db;

-- ========================
-- 1. Users Table
-- ========================
CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    student_id VARCHAR(50),
    department VARCHAR(50),
    role ENUM('student', 'delivery', 'admin') DEFAULT 'student',
    verified TINYINT(1) DEFAULT 0,
    points INT DEFAULT 0, -- For delivery gamification
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ========================
-- 2. Shops Table
-- ========================
CREATE TABLE shops (
    shop_id INT AUTO_INCREMENT PRIMARY KEY,
    shop_name VARCHAR(100) NOT NULL,
    description TEXT,
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insert demo shops
INSERT INTO shops (shop_name, description, location) VALUES
('Khan''s Kitchen', 'Delicious meals at affordable prices', 'Ground Floor, UIU'),
('Olimpiya Café', 'Snacks, burgers and coffee', 'Main Building'),
('Neptune Café', 'Healthy meals and drinks', 'UIU Cafeteria Zone');

-- ========================
-- 3. Menu Items Table
-- ========================
CREATE TABLE menu_items (
    item_id INT AUTO_INCREMENT PRIMARY KEY,
    shop_id INT,
    item_name VARCHAR(100) NOT NULL,
    description TEXT,
    price DECIMAL(10,2) NOT NULL,
    category ENUM('Breakfast','Lunch','Snacks','Drinks') NOT NULL,
    veg_nonveg ENUM('Veg','Non-Veg') DEFAULT 'Non-Veg',
    image_url VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (shop_id) REFERENCES shops(shop_id) ON DELETE CASCADE
);

-- ========================
-- 4. Orders Table
-- ========================
CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    shop_id INT,
    total_price DECIMAL(10,2) NOT NULL,
    payment_method ENUM('Cash','Bkash','Nagad') DEFAULT 'Cash',
    status ENUM('Pending','Accepted','Out for Delivery','Delivered','Cancelled') DEFAULT 'Pending',
    delivery_point VARCHAR(100), -- e.g. "Library", "Admin Building"
    classroom_no VARCHAR(50), -- optional if classroom delivery
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (shop_id) REFERENCES shops(shop_id) ON DELETE CASCADE
);

-- ========================
-- 5. Order Items Table
-- ========================
CREATE TABLE order_items (
    order_item_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    item_id INT,
    quantity INT NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE,
    FOREIGN KEY (item_id) REFERENCES menu_items(item_id) ON DELETE CASCADE
);

-- ========================
-- 6. Delivery Assignments
-- ========================
CREATE TABLE deliveries (
    delivery_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    delivery_user_id INT,
    status ENUM('Assigned','Picked Up','Delivered') DEFAULT 'Assigned',
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE,
    FOREIGN KEY (delivery_user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

-- ========================
-- 7. Coupons / Offers
-- ========================
CREATE TABLE coupons (
    coupon_id INT AUTO_INCREMENT PRIMARY KEY,
    shop_id INT,
    code VARCHAR(50) UNIQUE NOT NULL,
    description TEXT,
    discount_percent DECIMAL(5,2),
    start_date DATE,
    end_date DATE,
    FOREIGN KEY (shop_id) REFERENCES shops(shop_id) ON DELETE CASCADE
);

-- ========================
-- 8. Feedback Table
-- ========================
CREATE TABLE feedback (
    feedback_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    user_id INT,
    food_rating INT CHECK (food_rating BETWEEN 1 AND 5),
    delivery_rating INT CHECK (delivery_rating BETWEEN 1 AND 5),
    comments TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

-- ========================
-- 9. Leaderboard / Gamification
-- ========================
CREATE TABLE leaderboard (
    leaderboard_id INT AUTO_INCREMENT PRIMARY KEY,
    delivery_user_id INT,
    week_start DATE,
    week_end DATE,
    total_deliveries INT DEFAULT 0,
    points_earned INT DEFAULT 0,
    FOREIGN KEY (delivery_user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

-- ========================
-- 10. Sales Report (Optional Aggregation Table)
-- ========================
CREATE TABLE sales_report (
    report_id INT AUTO_INCREMENT PRIMARY KEY,
    shop_id INT,
    report_date DATE,
    total_orders INT DEFAULT 0,
    total_revenue DECIMAL(10,2) DEFAULT 0,
    FOREIGN KEY (shop_id) REFERENCES shops(shop_id) ON DELETE CASCADE
);
-- ========================
-- 11. Cart Table
-- ========================
CREATE TABLE cart (
    cart_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    item_id INT NOT NULL,
    quantity INT DEFAULT 1,
    added_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (item_id) REFERENCES menu_items(item_id) ON DELETE CASCADE
);
