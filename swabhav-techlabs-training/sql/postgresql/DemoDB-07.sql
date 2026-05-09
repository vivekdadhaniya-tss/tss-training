CREATE TABLE Friends (
    id SERIAL PRIMARY KEY,
    name VARCHAR(20),
    city VARCHAR(30)
);

INSERT INTO Friends (name, city) VALUES
('Matt', 'San Francisco'),
('Dave', 'Oakland'),
('Andrew', 'Blacksburg'),
('Todd', 'Chicago'),
('Blake', 'Atlanta'),
('Evan', 'Detroit'),
('Nick', 'New York City'),
('Zack', 'Seattle');

CREATE INDEX idx_friends_name
ON Friends(name);

SELECT *
FROM Friends
WHERE name = 'Matt';

ALTER TABLE Friends
ADD COLUMN isGraduated BOOLEAN;

UPDATE Friends SET isGraduated = true WHERE name = 'Matt';
UPDATE Friends SET isGraduated = false WHERE name = 'Dave';
UPDATE Friends SET isGraduated = true WHERE name = 'Andrew';
UPDATE Friends SET isGraduated = true WHERE name = 'Todd';
UPDATE Friends SET isGraduated = false WHERE name = 'Blake';
UPDATE Friends SET isGraduated = true WHERE name = 'Evan';
UPDATE Friends SET isGraduated = false WHERE name = 'Nick';
UPDATE Friends SET isGraduated = true WHERE name = 'Zack';

SELECT * FROM friends;


CREATE INDEX idx_friends_graduated_true
ON Friends(name)
WHERE isGraduated = true;

SELECT *
FROM Friends
WHERE isGraduated = true;


SELECT indexname, indexdef
FROM pg_indexes
WHERE tablename = 'friends';


EXPLAIN ANALYZE
SELECT * FROM friends
WHERE name = 'Zack';

DROP INDEX idx_friends_graduated_true;

--
CREATE TABLE articles(
id SERIAL,
title TEXT,
tags TEXT[]
);

INSERT INTO articles(title, tags) VALUES
('PostgreSQL Guide', ARRAY['postgres','database']),
('Java Basics', ARRAY['java','programming']),
('SQL Optimization', ARRAY['sql','postgres']);


CREATE INDEX idx_tags
ON articles
USING GIN(tags);


EXPLAIN ANALYZE
SELECT *
FROM articles
WHERE tags @> ARRAY['postgres'];


-- 
CREATE TABLE EmployeesTest (
id SERIAL PRIMARY KEY,
name VARCHAR(20),
city VARCHAR(20)
);

INSERT INTO EmployeesTest (name, city)
SELECT
'Name' || gs,
'City' || gs
FROM generate_series(1, 1000000) AS gs;

SELECT * FROM EmployeesTest;
