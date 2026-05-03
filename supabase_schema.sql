-- ============================================
-- SPICE BLAZE - SUPABASE DATABASE SCHEMA
-- Run this in Supabase SQL Editor
-- ============================================

-- Users Table
CREATE TABLE IF NOT EXISTS users (
    id BIGSERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    phone VARCHAR(20),
    password_hash VARCHAR(255) NOT NULL,
    role VARCHAR(20) DEFAULT 'customer' CHECK (role IN ('admin','customer')),
    avatar VARCHAR(255),
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Products Table
CREATE TABLE IF NOT EXISTS products (
    id BIGSERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    description TEXT,
    price DECIMAL(10,2) NOT NULL,
    weight VARCHAR(50),
    image_url VARCHAR(255),
    stock_qty INT DEFAULT 100,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Orders Table
CREATE TABLE IF NOT EXISTS orders (
    id BIGSERIAL PRIMARY KEY,
    order_id VARCHAR(20) UNIQUE NOT NULL,
    user_id BIGINT REFERENCES users(id) ON DELETE SET NULL,
    customer_name VARCHAR(100) NOT NULL,
    customer_email VARCHAR(150),
    customer_phone VARCHAR(20) NOT NULL,
    customer_address TEXT,
    subtotal DECIMAL(10,2) NOT NULL,
    delivery_fee DECIMAL(10,2) DEFAULT 0,
    total DECIMAL(10,2) NOT NULL,
    status VARCHAR(20) DEFAULT 'pending' CHECK (status IN ('pending','confirmed','packed','shipped','delivered','cancelled')),
    payment_method VARCHAR(50) DEFAULT 'Cash on Delivery',
    notes TEXT,
    whatsapp_sent BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Order Items Table
CREATE TABLE IF NOT EXISTS order_items (
    id BIGSERIAL PRIMARY KEY,
    order_id VARCHAR(20) NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id BIGINT REFERENCES products(id) ON DELETE CASCADE,
    product_name VARCHAR(150) NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    packed_qty INT DEFAULT 0,
    line_total DECIMAL(10,2) NOT NULL
);

-- Reviews Table
CREATE TABLE IF NOT EXISTS reviews (
    id BIGSERIAL PRIMARY KEY,
    user_id BIGINT REFERENCES users(id) ON DELETE SET NULL,
    order_id VARCHAR(20) REFERENCES orders(order_id) ON DELETE SET NULL,
    customer_name VARCHAR(100) NOT NULL,
    customer_email VARCHAR(150),
    rating INT NOT NULL CHECK (rating BETWEEN 1 AND 5),
    title VARCHAR(200),
    review_text TEXT NOT NULL,
    is_approved BOOLEAN DEFAULT FALSE,
    is_visible BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Sessions Table
CREATE TABLE IF NOT EXISTS sessions (
    id BIGSERIAL PRIMARY KEY,
    user_id BIGINT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    token VARCHAR(255) UNIQUE NOT NULL,
    expires_at TIMESTAMPTZ NOT NULL,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- ============================================
-- SEED PRODUCTS
-- ============================================
INSERT INTO products (name, description, price, weight, stock_qty) VALUES
('Original Cassava Crisps', 'Classic lightly salted cassava chips, crispy and golden.', 350.00, '100g', 200),
('Spicy Chilli Cassava Crisps', 'Fire-roasted chilli flavour with a bold kick.', 380.00, '100g', 150),
('BBQ Cassava Crisps', 'Smoky BBQ flavour, slow-baked to perfection.', 380.00, '100g', 120),
('Cheese & Herb Cassava Crisps', 'Creamy cheese with garden herbs blend.', 400.00, '100g', 100),
('Party Pack - Original', 'Family-size bag of original cassava crisps.', 750.00, '250g', 80),
('Party Pack - Mixed Flavours', 'Mix of all 4 flavours in one big bag.', 850.00, '250g', 60)
ON CONFLICT DO NOTHING;

-- ============================================
-- SEED REVIEWS
-- ============================================
INSERT INTO reviews (customer_name, customer_email, rating, title, review_text, is_approved) VALUES
('Nimal Perera', 'nimal@email.com', 5, 'Absolutely Addictive!', 'These cassava crisps are the best snack I have ever had. The spicy chilli flavour is incredible!', TRUE),
('Sanduni Silva', 'sanduni@email.com', 5, 'Perfect Snack', 'Crunchy, flavourful and fresh. Loved the cheese & herb variant. Will definitely order again!', TRUE),
('Kasun Fernando', 'kasun@email.com', 4, 'Great Quality', 'Very good product. Fast delivery and excellent packaging. The BBQ flavour is my favourite.', TRUE),
('Dilani Jayawardena', 'dilani@email.com', 5, 'Love It!', 'Ordered the party pack for a family gathering and everyone loved it. Great value for money.', TRUE)
ON CONFLICT DO NOTHING;
