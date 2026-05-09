/*====================================================
                TABLE WITH CHECK CONSTRAINT
====================================================*/

CREATE TABLE mailing_list (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR NOT NULL,
    last_name VARCHAR NOT NULL,
    email VARCHAR NOT NULL,
    CHECK (
        length(first_name) > 5
        AND length(last_name) > 5
    )
);


/*====================================================
                    DOMAIN
====================================================*/

-- Create a reusable domain for contact names
CREATE DOMAIN contact_name AS
    VARCHAR
    NOT NULL
    CHECK (length(VALUE) > 5);

-- Alter table to use domain as column type
ALTER TABLE mailing_list							
    ALTER COLUMN first_name TYPE contact_name,		 -- SET DATA TYPE 
    ALTER COLUMN last_name  TYPE contact_name;		 -- TYPE  


/*====================================================
                    INSERT TESTING
====================================================*/

-- Fails (length < 5)
INSERT INTO mailing_list (first_name, last_name, email)
VALUES ('Raj', 'Kum', 'raj.kum@example.com');

-- Fails (NULL not allowed in domain)
INSERT INTO mailing_list (first_name, last_name, email)
VALUES (NULL, 'Sharma', 'null@example.com');

--  Valid records
INSERT INTO mailing_list (first_name, last_name, email)
VALUES 
    ('Pranav', 'Sharma', 'pranav.sharma@example.com'),
    ('Aniruddha', 'Singhvi', 'aniruddha.singhvi@example.com'),
    ('Chaitanya', 'Deshmukh', 'chaitanya.deshmukh@example.com'),
    ('Bhavikesh', 'Kulkarni', 'bhavikesh.kulkarni@example.com');

-- View data
SELECT * FROM mailing_list;


/*====================================================
                COMPOSITE TYPE
====================================================*/

-- Create composite type
CREATE TYPE address AS (
    area   VARCHAR(30),
    city   VARCHAR(30),
    pincode BIGINT
);

-- Add composite column
ALTER TABLE mailing_list
ADD COLUMN address address;

-- Insert record with composite value
INSERT INTO mailing_list (first_name, last_name, email, address)
VALUES
    ('Aishwarya', 'Reddya', 'aishwarya.reddy@example.com', ROW('Hitech City', 'Hyderabad', 500081));

-- View full table
SELECT * FROM mailing_list;

-- View only composite column
SELECT address FROM mailing_list;

-- Extract individual fields
SELECT 
    (address).area AS area,
    (address).city AS city,
    (address).pincode AS pincode
FROM mailing_list;


/*====================================================
                        ENUM TYPE
====================================================*/

-- Create ENUM type
CREATE TYPE gender AS ENUM ('male','female');

-- Add ENUM column
ALTER TABLE mailing_list
ADD COLUMN gender gender;

-- Insert record with ENUM value
INSERT INTO mailing_list (first_name, last_name, email, address, gender)
VALUES (
    'Rajvir', 
    'Reddya', 
    'aishwarya.reddy@example.com', 
    ('Hitech City', 'Hyderabad', 500081), 
    'female'
);

-- Update ENUM value
UPDATE mailing_list
SET gender = 'male'
WHERE first_name = 'Rajvir' 
  AND last_name = 'Reddya';

SELECT * FROM mailing_list;



/*====================================================
        SECTION A — DOMAIN (Simple Level)
====================================================*/

-- 1) Domain for positive numbers
CREATE DOMAIN positive_number AS INTEGER
CHECK (VALUE > 0);

-- 2) Domain for basic email validation
CREATE DOMAIN valid_email AS VARCHAR(100)
CHECK (VALUE LIKE '%@%');

-- 3) Table using domains
CREATE TABLE students (
    student_id   SERIAL PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    age          positive_number,
    email        valid_email
);

-- 4) Insert valid records
INSERT INTO students (student_name, age, email) 
VALUES 
('Rohan Sharma', 20, 'rohan.sharma@example.com'),
('Priya Singh',  22, 'priya.singh@example.com');

-- Invalid (negative age)
INSERT INTO students (student_name, age, email) 
VALUES ('Amit Kumar', -5, 'amit.kumar@example.com');

-- Invalid (email without @)
INSERT INTO students (student_name, age, email) 
VALUES ('Sneha Reddy', 25, 'sneha.reddy.example.com');

-- Modify domain to allow zero
ALTER DOMAIN positive_number
DROP CONSTRAINT positive_number_check;

ALTER DOMAIN positive_number
ADD CONSTRAINT positive_number_check CHECK (VALUE >= 0);


/*====================================================
            SECTION B — ENUM (Simple Level)
====================================================*/

-- 5) Create ENUM for payment status
CREATE TYPE payment_status AS ENUM 
('Pending', 'Completed', 'Failed');

-- 6) Create payments table
CREATE TABLE payments (
    payment_id SERIAL PRIMARY KEY,
    amount     NUMERIC(8,2),
    status     payment_status
);

-- Insert valid records
INSERT INTO payments (amount, status) VALUES
(1500.00, 'Pending'),
(2500.50, 'Completed'),
(500.75,  'Failed');

-- Invalid ENUM value
INSERT INTO payments (amount, status) 
VALUES (1200.00, 'Processing');

-- 8) Add new ENUM value
ALTER TYPE payment_status 
ADD VALUE 'Processing';

-- Now valid
INSERT INTO payments (amount, status) 
VALUES (1200.00, 'Processing');


/*====================================================
        SECTION C — COMPOSITE TYPE (Simple Level)
====================================================*/

-- 9) Create composite type
CREATE TYPE simple_address AS (
    city  VARCHAR(50),
    state VARCHAR(50)
);

-- 10) Create customers table
CREATE TABLE customers (
    customer_id   SERIAL PRIMARY KEY,
    customer_name VARCHAR(100),
    address       simple_address
);

-- Insert records
INSERT INTO customers (customer_name, address) VALUES
('Rahul Verma',  ROW('Mumbai',     'Maharashtra')),
('Ananya Singh', ROW('Bengaluru',  'Karnataka'));

-- 11) Select name and city
SELECT 
    customer_name,
    (address).city AS city
FROM customers;

-- 12) Update composite field
UPDATE customers
SET address.state = 'Goa'
WHERE customer_name = 'Rahul Verma';

-- Verify update
SELECT 
    customer_name, 
    (address).city, 
    (address).state 
FROM customers;