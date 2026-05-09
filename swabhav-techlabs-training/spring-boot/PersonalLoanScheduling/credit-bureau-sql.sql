-- =====================================================
-- RESET SCHEMA (FOR CLEAN TEST RUN)
-- =====================================================
-- DROP SCHEMA public CASCADE;
-- CREATE SCHEMA public;

-- =====================================================
-- ENABLE UUID GENERATION
-- =====================================================
-- Requires pgcrypto extension
-- CREATE EXTENSION IF NOT EXISTS "pgcrypto";

-- =====================================================
-- SET DEFAULT UUID GENERATION
-- =====================================================
ALTER TABLE citizens
ALTER COLUMN id SET DEFAULT gen_random_uuid();

ALTER TABLE trade_lines
ALTER COLUMN id SET DEFAULT gen_random_uuid();


-- =====================================================
-- INSERT CITIZENS (INDIAN DATASET)
-- =====================================================
INSERT INTO citizens (pan_number, first_name, last_name) VALUES
('ABCDE1234D', 'Tanmay', 'Jotangia'),
('PQRSX1234A', 'Smit', 'Patel'),
('LMNOP5678B', 'Vivek', 'Dadhaniya'),
('ZXCVB9876C', 'Vrunda', 'Chavda'),
('QWERT1234D', 'Bhavika', 'Chhatbar'),
('ASDFG5678E', 'Divyrajsingh', 'Sindhav'),
('HJKLO1234F', 'Neel', 'Chhatbar'),
('BNMZX9876G', 'Amit', 'Shah'),
('TYUIO5432H', 'Pooja', 'Verma'),
('GHJKL6789I', 'Ravi', 'Kumar')
ON CONFLICT (pan_number) DO NOTHING;


-- =====================================================
-- INSERT TRADE LINES (LOANS)
-- ONLY ACTIVE LOANS SHOULD COUNT IN EMI CALCULATION
-- =====================================================

-- ==============================
-- TANMAY JOTANGIA
-- ==============================
INSERT INTO trade_lines (citizen_id, bank_name, loan_amount, monthly_emi, status)
SELECT id, 'HDFC Bank', 500000, 15000, 'ACTIVE'
FROM citizens WHERE pan_number = 'ABCDE1234D';

INSERT INTO trade_lines (citizen_id, bank_name, loan_amount, monthly_emi, status)
SELECT id, 'ICICI Bank', 200000, 6000, 'CLOSED'
FROM citizens WHERE pan_number = 'ABCDE1234D';


-- ==============================
-- SMIT PATEL
-- ==============================
INSERT INTO trade_lines (citizen_id, bank_name, loan_amount, monthly_emi, status)
SELECT id, 'SBI', 300000, 9000, 'ACTIVE'
FROM citizens WHERE pan_number = 'PQRSX1234A';


-- ==============================
-- VIVEK DADHANIYA
-- ==============================
INSERT INTO trade_lines (citizen_id, bank_name, loan_amount, monthly_emi, status)
SELECT id, 'Axis Bank', 700000, 20000, 'ACTIVE'
FROM citizens WHERE pan_number = 'LMNOP5678B';

INSERT INTO trade_lines (citizen_id, bank_name, loan_amount, monthly_emi, status)
SELECT id, 'HDFC Bank', 100000, 3000, 'ACTIVE'
FROM citizens WHERE pan_number = 'LMNOP5678B';


-- ==============================
-- VRUNDA CHAVDA
-- ==============================
INSERT INTO trade_lines (citizen_id, bank_name, loan_amount, monthly_emi, status)
SELECT id, 'ICICI Bank', 400000, 12000, 'ACTIVE'
FROM citizens WHERE pan_number = 'ZXCVB9876C';


-- ==============================
-- BHAVIKA CHHATBAR
-- ==============================
INSERT INTO trade_lines (citizen_id, bank_name, loan_amount, monthly_emi, status)
SELECT id, 'SBI', 250000, 7000, 'CLOSED'
FROM citizens WHERE pan_number = 'QWERT1234D';


-- ==============================
-- DIVYRAJSINGH SINDHAV
-- ==============================
INSERT INTO trade_lines (citizen_id, bank_name, loan_amount, monthly_emi, status)
SELECT id, 'HDFC Bank', 800000, 25000, 'ACTIVE'
FROM citizens WHERE pan_number = 'ASDFG5678E';


-- ==============================
-- NEEL CHHATBAR
-- ==============================
INSERT INTO trade_lines (citizen_id, bank_name, loan_amount, monthly_emi, status)
SELECT id, 'Axis Bank', 150000, 5000, 'ACTIVE'
FROM citizens WHERE pan_number = 'HJKLO1234F';

INSERT INTO trade_lines (citizen_id, bank_name, loan_amount, monthly_emi, status)
SELECT id, 'SBI', 50000, 2000, 'CLOSED'
FROM citizens WHERE pan_number = 'HJKLO1234F';


-- ==============================
-- AMIT SHAH
-- ==============================
INSERT INTO trade_lines (citizen_id, bank_name, loan_amount, monthly_emi, status)
SELECT id, 'HDFC Bank', 600000, 18000, 'ACTIVE'
FROM citizens WHERE pan_number = 'BNMZX9876G';


-- ==============================
-- POOJA VERMA
-- ==============================
INSERT INTO trade_lines (citizen_id, bank_name, loan_amount, monthly_emi, status)
SELECT id, 'ICICI Bank', 350000, 11000, 'ACTIVE'
FROM citizens WHERE pan_number = 'TYUIO5432H';


-- ==============================
-- RAVI KUMAR
-- ==============================
INSERT INTO trade_lines (citizen_id, bank_name, loan_amount, monthly_emi, status)
SELECT id, 'SBI', 450000, 13000, 'ACTIVE'
FROM citizens WHERE pan_number = 'GHJKL6789I';


-- =====================================================
-- VERIFICATION QUERIES
-- =====================================================
SELECT * FROM citizens;

-- SELECT * FROM trade_lines;