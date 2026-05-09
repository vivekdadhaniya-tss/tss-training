CREATE TABLE category (
	category_id SERIAL PRIMARY KEY,
	cayegory_name VARCHAR(100) NOT NULL,
	category_code VARCHAR(20) UNIQUE NOT NULL,
	description TEXT,
	is_active BOOLEAN DEFAULT TRUE,
	created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE product (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    price NUMERIC(10,2) CHECK (price >= 0),
    quantity INTEGER DEFAULT 5,
    manufacture_date DATE,
    expiry_date DATE,
    category_id INTEGER,
    product_code CHAR(8) UNIQUE,
    product_details JSONB,

    CONSTRAINT chk_expiry_date CHECK (expiry_date > manufacture_date),

    CONSTRAINT fk_category
        FOREIGN KEY (category_id)
        REFERENCES category(category_id)
);

CREATE TABLE customer (
	customer_id SERIAL PRIMARY KEY,
	first_name VARCHAR(50) NOT NULL,
	last_name VARCHAR(50) NOT NULL,
	email VARCHAR(100) UNIQUE NOT NULL,
	phone VARCHAR(15),
	address TEXT,
	city VARCHAR(50),
	country VARCHAR(50) DEFAULT 'India',
	is_active BOOLEAN DEFAULT TRUE,
	created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER,
    order_date DATE NOT NULL,
    total_amount NUMERIC(12,2) CHECK (total_amount >= 0),
    status VARCHAR(20) CHECK (status IN ('Pending', 'Shipped', 'Delivered', 'Cancelled')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_customer
        FOREIGN KEY (customer_id)
        REFERENCES customer(customer_id)
        ON DELETE CASCADE
);

CREATE TABLE invoice (
    invoice_id SERIAL PRIMARY KEY,
    amount NUMERIC(10,2),
    tax NUMERIC(10,2),
    total_amount NUMERIC(10,2) GENERATED ALWAYS AS (amount + tax) STORED
);