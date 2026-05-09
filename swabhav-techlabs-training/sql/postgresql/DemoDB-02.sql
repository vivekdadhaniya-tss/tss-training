-- =====================================================
-- Topic 1: Create Table and Insert Data
-- Question: Create a sales table and insert sample data.
-- =====================================================

CREATE TABLE sales (
    brand VARCHAR NOT NULL,
    segment VARCHAR NOT NULL,
    quantity INT NOT NULL,
    PRIMARY KEY (brand, segment)
);

INSERT INTO sales (brand, segment, quantity)
VALUES
('ABC', 'Premium', 100),
('ABC', 'Basic', 200),
('XYZ', 'Premium', 100),
('XYZ', 'Basic', 300)
RETURNING *;

-- =====================================================
-- Topic 2: UNION ALL (Manual GROUPING SETS using Set Operations)
-- Question: Generate detailed totals, brand totals,
-- segment totals, and grand total using UNION ALL.
-- =====================================================

SELECT brand, segment, SUM(quantity)
FROM sales
GROUP BY brand, segment

UNION ALL

SELECT brand, NULL, SUM(quantity)
FROM sales
GROUP BY brand

UNION ALL

SELECT NULL, segment, SUM(quantity)
FROM sales
GROUP BY segment

UNION ALL

SELECT NULL, NULL, SUM(quantity)
FROM sales;

-- =====================================================
-- Topic 3: GROUPING SETS
-- Question: Generate multiple grouping combinations
-- (brand-segment, brand total, segment total, grand total)
-- using GROUPING SETS.
-- =====================================================

SELECT 
    brand,
    segment,
    SUM(quantity) AS total_quantity
FROM sales
GROUP BY GROUPING SETS (
    (brand, segment),
    (brand),
    (segment),
    ()
);

-- =====================================================
-- Topic 4: CUBE
-- Question: Generate all possible subtotal combinations
-- of brand and segment using CUBE.
-- =====================================================

SELECT
    brand,
    segment,
    SUM(quantity) AS total_quantity
FROM sales
GROUP BY CUBE (brand, segment)
ORDER BY brand, segment;

-- =====================================================
-- Topic 5: CUBE with HAVING (Filter Only Detail Rows)
-- Question: Display only detailed rows (exclude subtotals)
-- from CUBE using GROUPING function.
-- =====================================================

SELECT
    brand,
    segment,
    SUM(quantity) AS total_quantity
FROM sales
GROUP BY CUBE (brand, segment)
HAVING GROUPING(brand) = 0
   AND GROUPING(segment) = 0
ORDER BY brand, segment;

-- =====================================================
-- Topic 6: ROLLUP
-- Question: Generate hierarchical totals
-- (brand-segment → brand total → grand total)
-- using ROLLUP.
-- =====================================================

SELECT
    brand,
    segment,
    SUM(quantity) AS total_quantity
FROM sales
GROUP BY ROLLUP (brand, segment)
ORDER BY brand, segment;

