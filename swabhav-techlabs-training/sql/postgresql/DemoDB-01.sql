-- ================================
-- DEMO TABLE QUERIES
-- ================================

-- 1.) Create a demo table with a single integer column
CREATE TABLE demo (num int);

-- 2.) Insert values into the demo table, including a NULL
INSERT INTO demo VALUES (1), (2), (3), (NULL);

-- 3.) Select all rows from demo table ordered by num in descending order
SELECT * FROM demo ORDER BY num DESC;

-- 4.) Select all rows from demo table ordered by num in ascending order
SELECT * FROM demo ORDER BY num ASC;

-- 5.) Select all rows from demo table ordered by num ascending, placing NULLs first
SELECT * FROM demo ORDER BY num ASC NULLS FIRST;

-- 6.) Select all rows from demo table ordered by num descending, placing NULLs last
SELECT * FROM demo ORDER BY num DESC NULLS LAST;

-- 7.) Select all rows from demo table ordered by num descending
SELECT * FROM demo ORDER BY num DESC;

-- 8.) Select all rows from demo table where num is NULL
SELECT * FROM demo WHERE num IS NULL;


-- ================================
-- EMPLOYEE TABLE QUERIES (Self-Join / Hierarchy)
-- ================================

-- 9.) Create an employee table with self-referencing manager_id
CREATE TABLE employee (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(255) NOT NULL,
    last_name VARCHAR(255) NOT NULL,
    manager_id INT,
    FOREIGN KEY (manager_id)
        REFERENCES employee(employee_id)
        ON DELETE CASCADE
);

-- 10.) Insert employees into the employee table with hierarchical manager relationships
INSERT INTO employee (employee_id, first_name, last_name, manager_id)
VALUES
(1, 'Windy', 'Hays', NULL),
(2, 'Ava', 'Christensen', 1),
(3, 'Hassan', 'Conner', 1),
(4, 'Anna', 'Reeves', 2),
(5, 'Sau', 'Norman', 2),
(6, 'Kelsie', 'Hays', 3),
(7, 'Tory', 'Goff', 3),
(8, 'Salley', 'Lester', 3);

-- 11.) Select all rows from the employee table
SELECT * FROM employee;

-- 12.) Select employee names along with their manager names using self-join
SELECT e.employee_id,
    e.first_name || ' ' || e.last_name AS employee,
    m.first_name || ' ' || m.last_name AS manager
FROM employee e
INNER JOIN employee m 
	ON e.manager_id = m.employee_id
ORDER BY manager;
