-- =========================
-- 1.) ACCOUNTS TABLE EXAMPLES
-- =========================

-- 1.1) Create accounts table
CREATE TABLE accounts (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(50) CHECK (length(password) >= 4) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- email VARCHAR(255) UNIQUE NOT NULL
--      CHECK (email ~ '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$'),

-- 1.2) Show current timestamp
SELECT CURRENT_TIMESTAMP;

-- 1.3) Get accounts table columns from information_schema
SELECT * FROM information_schema.columns
WHERE TABLE_NAME = 'accounts'
ORDER BY ordinal_position;

-- 1.4) Insert multiple users into accounts
INSERT INTO accounts (username, password, email)
VALUES
('john_doe', 'pass1234', 'john@example.com'),
('jane_smith', 'abcd1234', 'jane@example.com'),
('alex_king', 'king2024', 'alex@example.com'),
('maria_lopez', 'maria123', 'maria@example.com'),
('david_lee', 'davidpass', 'david@example.com'),
('sarah_connor', 'terminator', 'sarah@example.com'),
('michael_b', 'mbrown22', 'michael@example.com'),
('linda_white', 'whitepass', 'linda@example.com'),
('chris_green', 'green123', 'chris@example.com'),
('emma_wilson', 'emma2024', 'emma@example.com'),
('noah_clark', 'clarkpass', 'noah@example.com'),
('olivia_hall', 'olivia99', 'olivia@example.com'),
('liam_adams', 'liamsecure', 'liam@example.com'),
('ava_turner', 'ava2024', 'ava@example.com'),
('william_scott', 'scott123', 'william@example.com'),
('mia_baker', 'bakerpass', 'mia@example.com'),
('james_carter', 'james007', 'james@example.com'),
('charlotte_evans', 'charlotte1', 'charlotte@example.com'),
('benjamin_morris', 'benjamin22', 'benjamin@example.com'),
('amelia_cooper', 'amelia2024', 'amelia@example.com');

-- 1.5) Select all accounts
SELECT * FROM accounts;



-- =========================
-- 2.) TEMPORARY TABLE EXAMPLES
-- =========================

-- 2.1) Create temporary table temp
CREATE TEMPORARY TABLE temp (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    empid VARCHAR(20) UNIQUE,
    age INT CHECK (age > 18),
    salary NUMERIC(10,2) DEFAULT 10000
);

-- 2.2) Insert records into temp
INSERT INTO temp (name, empid, age, salary) VALUES
('John Smith', 'E001', 25, 12000),
('Alice Brown', 'E002', 30, 15000),
('Robert King', 'E003', 28, 11000),
('Maria Garcia', 'E004', 35, 18000),
('David Lee', 'E005', 40, 20000),
('Sophia Clark', 'E006', 22, 10000),
('James Hall', 'E007', 27, 13000),
('Olivia Allen', 'E008', 29, 14000),
('Michael Young', 'E009', 33, 17000),
('Emma Hernandez', 'E010', 26, 12500),
('William Wright', 'E011', 31, 16000),
('Ava Lopez', 'E012', 24, 10000),
('Benjamin Hill', 'E013', 45, 22000),
('Charlotte Scott', 'E014', 38, 19000),
('Daniel Green', 'E015', 23, 10500),
('Amelia Adams', 'E016', 34, 17500),
('Matthew Baker', 'E017', 29, 14500),
('Harper Nelson', 'E018', 21, 10000),
('Joseph Carter', 'E019', 36, 18500),
('Evelyn Mitchell', 'E020', 32, 15500);

-- 2.3) Select all from temp
SELECT * FROM temp;



-- =========================
-- 3.) EMPDETAIL AND SEQUENCES EXAMPLES
-- =========================

-- 3.1) Create sequence empno_seq
CREATE SEQUENCE empno_seq
START 1000
INCREMENT 1;

-- 3.2) Create EmpDetail table
CREATE TABLE IF NOT EXISTS EmpDetail (
	EmpId BIGSERIAL PRIMARY KEY,
	EmpNo INT DEFAULT nextval('empno_seq'),
	EmpName VARCHAR(100) NOT NULL
);

-- 3.3) Insert employees into EmpDetail
INSERT INTO EmpDetail (EmpName) VALUES
('Aarav Sharma'),
('Vivaan Patel'),
('Aditya Singh'),
('Vihaan Kumar'),
('Arjun Reddy'),
('Sai Krishna'),
('Ishaan Verma'),
('Rohan Gupta'),
('Kabir Mehta'),
('Ananya Iyer');

-- 3.4) Select all from EmpDetail
SELECT * FROM EmpDetail;

-- 3.5) Restart empno_seq
ALTER SEQUENCE empno_seq RESTART;

-- 3.6) Create EmpDetailAuto table with formatted EmpNo
CREATE TABLE IF NOT EXISTS EmpDetailAuto (
    EmpId BIGSERIAL PRIMARY KEY,
    EmpNo VARCHAR(20) DEFAULT ('TSS-' || nextval('empno_seq')),
    EmpName VARCHAR(100) NOT NULL
);

-- 3.7) Insert employees into EmpDetailAuto
INSERT INTO EmpDetailAuto (EmpName) VALUES
('Rahul Sharma'),
('Priya Verma'),
('Arjun Mehta');

-- 3.8) Select all from EmpDetailAuto
SELECT * FROM EmpDetailAuto;

-- 3.9) Add Salary and Tax columns to EmpDetailAuto
ALTER TABLE EmpDetailAuto
ADD COLUMN Salary NUMERIC(10,2),
ADD COLUMN Tax NUMERIC(10,2)
    GENERATED ALWAYS AS (Salary * 0.10) STORED;

-- 3.10) Update Salary for Rahul Sharma
UPDATE EmpDetailAuto
SET Salary = 50000
WHERE EmpName = 'Rahul Sharma';

-- 3.11) Insert employee with Salary
INSERT INTO EmpDetailAuto (EmpName, Salary) VALUES
('Raj Gupta', 10000);

-- 3.12) Select EmpName, Salary, Tax from EmpDetailAuto
SELECT EmpName, Salary, Tax FROM EmpDetailAuto;



-- =========================
-- 4.) TEMPORARY USERS TABLE EXAMPLES
-- =========================

-- 4.1) Create temporary table with UUID
CREATE TEMP TABLE temp_users (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

-- 4.2) Insert records into temp_users
INSERT INTO temp_users (name) VALUES
('Vivek'),
('Tanmay'),
('Divyaraj');

-- 4.3) Select all from temp_users
SELECT * FROM temp_users;




-- =========================
-- 5.) JSON / SHIRTS TABLE EXAMPLES
-- =========================

-- 5.1) Create shirts table with JSONB properties
CREATE TABLE shirts (
    id SERIAL PRIMARY KEY,
    name VARCHAR NOT NULL,
    properties JSONB
);

-- 5.2) Insert records into shirts
INSERT INTO shirts (name, properties)
VALUES 
('Ink Fusion', '{"color": "white", "size": ["S", "M", "L"]}'),
('ThreadVerse', '{"color": "black", "size": ["S", "M", "XL"]}');

-- 5.3) Select all from shirts
SELECT * FROM shirts;

-- 5.4) Select color from JSON
SELECT name, properties->>'color' AS color
FROM shirts;

-- 5.5) Select sizes from JSON
SELECT name, properties->'size' AS sizes
FROM shirts;

-- 5.6) Simple SELECT JSON
SELECT 
    name,
    properties->>'color' AS color,
    properties->>'size'  AS size
FROM shirts;

-- 5.7) Show size as JSON
SELECT 
    name,
    properties->>'color' AS color,
    properties->'size'  AS size
FROM shirts;

-- 5.8) WHERE with TEXT check
SELECT 
    name,
    properties->>'color' AS color,
    properties->>'size'  AS size
FROM shirts
WHERE properties->>'color' = 'white';

-- 5.9) Wrong array check using ->>
SELECT 
    name,
    properties->>'color' AS color,
    properties->>'size'  AS size
FROM shirts
WHERE properties->>'size' = 'XL';

-- 5.10) Correct way to check inside JSON array
SELECT 
    name,
    properties->>'color' AS color,
    properties->>'size'  AS size
FROM shirts
WHERE properties->'size' ? 'XL';

-- 5.11) Correct JSON array check
SELECT 
    name,
    properties->>'color' AS color,
    properties->'size'  AS size
FROM shirts
WHERE properties->'size' = '["S", "M", "L"]';

-- 5.12) Select first element in size array
SELECT 
    name,
    properties->>'color' AS color,
    properties->'size'->>0 AS first_size
FROM shirts;

