-- ============================================
-- Create employees table
-- ============================================

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(255) NOT NULL,
    last_name VARCHAR(255) NOT NULL,
    salary DECIMAL(10, 2) NOT NULL
);

-- Insert data into employees
INSERT INTO employees (first_name, last_name, salary)
VALUES
('Bob', 'Williams', 45000.00),
('Charlie', 'Davis', 55000.00),
('David', 'Jones', 50000.00),
('Ema', 'Brown', 48000.00),
('Frank', 'Miller', 52000.00),
('Grace', 'Wilson', 49000.00),
('Harry', 'Taylor', 53000.00),
('Ivy', 'Moore', 47000.00),
('Jack', 'Anderson', 56000.00),
('Kate', 'Hill', 44000.00),
('Liam', 'Clark', 59000.00),
('Mia', 'Parker', 42000.00);

-- View all employees
SELECT * FROM employees;


-- ============================================
-- Create managers table
-- ============================================

CREATE TABLE managers (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(255) NOT NULL,
    last_name VARCHAR(255) NOT NULL,
    salary DECIMAL(10,2) NOT NULL
);

-- Insert data into managers
INSERT INTO managers (first_name, last_name, salary)
VALUES
('John', 'Doe', 60000.00),
('Jane', 'Smith', 55000.00),
('Alice', 'Johnson', 58000.00);

-- View all managers
SELECT * FROM managers;


-- ============================================
-- Using ANY operator with equality (=)
-- Returns employees whose salary matches
-- ANY salary from the managers table
-- (Equivalent to IN operator)
-- ============================================

SELECT * 
FROM employees
WHERE salary = ANY(
    SELECT salary FROM managers
);


-- ============================================
-- Using ANY operator with greater than (>)
-- Returns employees whose salary is greater than
-- at least one manager's salary
-- ============================================

SELECT * 
FROM employees
WHERE salary > ANY(
    SELECT salary FROM managers
);


-- ============================================
-- Using ANY operator with less than (<)
-- Returns employees whose salary is less than
-- at least one manager's salary
-- EXPLAIN ANALYZE shows execution plan and performance
-- ============================================

EXPLAIN ANALYZE
SELECT * 
FROM employees
WHERE salary < ANY(
    SELECT salary FROM managers
);


-- ============================================
-- Compare salary with the highest manager salary
-- Subquery returns highest salary using
-- GROUP BY + ORDER BY DESC + LIMIT 1
-- EXPLAIN ANALYZE shows execution details
-- ============================================

EXPLAIN ANALYZE
SELECT * 
FROM employees
WHERE salary < (
    SELECT salary FROM managers
    GROUP BY salary
    ORDER BY salary DESC
    LIMIT 1
);


-- ============================================
-- Using ALL operator with greater than (>)
-- Returns employees whose salary is greater than
-- ALL manager salaries (greater than highest manager)
-- ============================================

SELECT * FROM employees
WHERE salary > ALL (
    SELECT salary FROM managers
);


-- ============================================
-- Using ALL operator with less than (<)
-- Returns employees whose salary is less than
-- ALL manager salaries (less than lowest manager)
-- ============================================

SELECT * FROM employees
WHERE salary < ALL (
    SELECT salary FROM managers
);