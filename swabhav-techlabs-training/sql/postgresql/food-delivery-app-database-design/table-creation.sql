-- =====================================================
-- FOOD DELIVERY SYSTEM DATABASE SETUP
-- =====================================================


-- =====================================================
-- 1. USERS TABLE
-- =====================================================

CREATE TABLE users (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) NOT NULL,
    email VARCHAR(255) NOT NULL,
    password VARCHAR(255) NOT NULL,
    role VARCHAR(20) NOT NULL,
    address VARCHAR(500),
    is_available BOOLEAN DEFAULT TRUE,
    average_rating DECIMAL(3,2) DEFAULT 0.00,
    total_ratings INT DEFAULT 0,
    total_deliveries INT DEFAULT 0,
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),

    CONSTRAINT uq_users_email UNIQUE (email),
    CONSTRAINT uq_users_phone UNIQUE (phone),
    CONSTRAINT chk_users_role CHECK (role IN ('ADMIN','CUSTOMER','DELIVERY_AGENT')),
    CONSTRAINT chk_users_rating CHECK (average_rating >= 0 AND average_rating <= 5),
    CONSTRAINT chk_users_email_fmt CHECK (email ~* '^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$'),
    CONSTRAINT chk_users_phone_fmt CHECK (phone ~ '^\d{10}$')
);

CREATE INDEX idx_users_role ON users(role);
CREATE INDEX idx_users_available ON users(is_available)
WHERE role='DELIVERY_AGENT';

-- =====================================================
-- 2. CATEGORIES TABLE
-- =====================================================

CREATE TABLE categories (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),

    CONSTRAINT uq_categories_name UNIQUE(name)
);

-- =====================================================
-- 3. MENU ITEMS TABLE
-- =====================================================

CREATE TABLE menu_items (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    category_id BIGINT NOT NULL,
    available BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),

    CONSTRAINT fk_menu_items_category
        FOREIGN KEY(category_id)
        REFERENCES categories(id)
        ON DELETE RESTRICT,			-- You cannot delete a category if menu items are still using it.

	CONSTRAINT uq_menu_items_name UNIQUE(name),
    CONSTRAINT chk_menu_items_price CHECK(price > 0)
);

CREATE INDEX idx_menu_items_category ON menu_items(category_id);
CREATE INDEX idx_menu_items_available ON menu_items(available);

-- =====================================================
-- 4. CARTS TABLE
-- =====================================================

CREATE TABLE carts (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP NOT NULL DEFAULT NOW(),

    CONSTRAINT uq_carts_customer UNIQUE(customer_id),
	
    CONSTRAINT fk_carts_customer
        FOREIGN KEY(customer_id)
        REFERENCES users(id)
        ON DELETE CASCADE			-- If a user is deleted, automatically delete the related cart.
);

-- =====================================================
-- 5. CART ITEMS TABLE
-- =====================================================

CREATE TABLE cart_items (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    cart_id BIGINT NOT NULL,
    menu_item_id BIGINT NOT NULL,
    menu_item_name VARCHAR(200) NOT NULL,
    price_at_add_time DECIMAL(10,2) NOT NULL,
    quantity INT NOT NULL,

    CONSTRAINT fk_cart_items_cart
        FOREIGN KEY(cart_id)
        REFERENCES carts(id)
        ON DELETE CASCADE,		-- If a cart is deleted, all items inside that cart are automatically deleted.

    CONSTRAINT fk_cart_items_menu_item
        FOREIGN KEY(menu_item_id)
        REFERENCES menu_items(id)
        ON DELETE RESTRICT,		-- A menu_item cannot be deleted if it is used in cart_items.

    CONSTRAINT uq_cart_items_unique UNIQUE(cart_id,menu_item_id),	-- A cart cannot contain the same item twice as separate rows.
    CONSTRAINT chk_cart_items_qty CHECK(quantity > 0),
    CONSTRAINT chk_cart_items_price CHECK(price_at_add_time >= 0)
);

CREATE INDEX idx_cart_items_cart ON cart_items(cart_id);

-- =====================================================
-- 6. ORDERS TABLE
-- =====================================================

CREATE TABLE orders (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    order_number VARCHAR(30) NOT NULL,
    customer_id BIGINT NOT NULL,
    sub_total DECIMAL(10,2) NOT NULL,
    discount_amount DECIMAL(10,2) NOT NULL DEFAULT 0,
    tax_amount DECIMAL(10,2) NOT NULL DEFAULT 0,
    delivery_fee DECIMAL(10,2) NOT NULL DEFAULT 0,
    final_amount DECIMAL(10,2) NOT NULL,
    status VARCHAR(30) NOT NULL DEFAULT 'CREATED',
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP NOT NULL DEFAULT NOW(),
    delivered_at TIMESTAMP,

    CONSTRAINT uq_orders_number UNIQUE(order_number),

    CONSTRAINT fk_orders_customer
        FOREIGN KEY(customer_id)
        REFERENCES users(id)
        ON DELETE RESTRICT,		-- If user exist in order table then user not deleted

    CONSTRAINT chk_orders_status CHECK(
        status IN ('CREATED','PAID','ASSIGNED','OUT_FOR_DELIVERY','DELIVERED','CANCELLED')
    ),

    CONSTRAINT chk_orders_amounts CHECK(
        sub_total >= 0 AND
        discount_amount >= 0 AND
        tax_amount >= 0 AND
        delivery_fee >= 0 AND
        final_amount >= 0
    )
);

CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_orders_status ON orders(status);

-- =====================================================
-- 7. ORDER ITEMS TABLE
-- =====================================================

CREATE TABLE order_items (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    order_id BIGINT NOT NULL,
    menu_item_id BIGINT NOT NULL,
    menu_item_name VARCHAR(200) NOT NULL,
    price_at_purchase DECIMAL(10,2) NOT NULL,
    quantity INT NOT NULL,

    CONSTRAINT fk_order_items_order
        FOREIGN KEY(order_id)
        REFERENCES orders(id)
        ON DELETE CASCADE,		-- If order is deleted then order-item also deleted

    CONSTRAINT fk_order_items_menu_item
        FOREIGN KEY(menu_item_id)
        REFERENCES menu_items(id)
        ON DELETE RESTRICT,		-- If menu-item exist in order-item then menu-item not deleted

	CONSTRAINT uq_order_items UNIQUE(order_id, menu_item_id),	-- prevent duplication
    CONSTRAINT chk_order_items_qty CHECK(quantity > 0),
    CONSTRAINT chk_order_items_price CHECK(price_at_purchase >= 0)
);

CREATE INDEX idx_order_items_order ON order_items(order_id);

-- =====================================================
-- 8. PAYMENTS TABLE
-- =====================================================

CREATE TABLE payments (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    order_id BIGINT NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    mode VARCHAR(20) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'PENDING',
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    paid_at TIMESTAMP,

    CONSTRAINT fk_payments_order
        FOREIGN KEY(order_id)
        REFERENCES orders(id)
        ON DELETE RESTRICT,		-- If order exist in payment then order is not deleted

    CONSTRAINT chk_payments_mode CHECK(mode IN ('CASH','UPI')),
    CONSTRAINT chk_payments_status CHECK(status IN ('PENDING','SUCCESS','FAILED')),
    CONSTRAINT chk_payments_amount CHECK(amount > 0)
);

CREATE INDEX idx_payments_order ON payments(order_id);
CREATE INDEX idx_payments_status ON payments(status);

-- =====================================================
-- 9. DELIVERY ASSIGNMENTS TABLE
-- =====================================================

CREATE TABLE delivery_assignments (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    order_id BIGINT NOT NULL,
    agent_id BIGINT NOT NULL,
    assigned_at TIMESTAMP NOT NULL DEFAULT NOW(),
    delivered_at TIMESTAMP,

    CONSTRAINT uq_delivery_order UNIQUE(order_id),

    CONSTRAINT fk_delivery_order
        FOREIGN KEY(order_id)
        REFERENCES orders(id)
        ON DELETE RESTRICT,

    CONSTRAINT fk_delivery_agent
        FOREIGN KEY(agent_id)
        REFERENCES users(id)
        ON DELETE RESTRICT
);

CREATE INDEX idx_delivery_agent ON delivery_assignments(agent_id);

-- =====================================================
-- DEFAULT ADMIN USER
-- =====================================================

INSERT INTO users(name,phone,email,password,role)
VALUES ('Admin','1111111111','admin@food.com','admin123','ADMIN');


DROP SCHEMA public CASCADE;
CREATE SCHEMA public;