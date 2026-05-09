CREATE TABLE student (
    student_id SERIAL PRIMARY KEY,
    roll_number INT NOT NULL UNIQUE,
    name VARCHAR(50) NOT NULL,
    age INT NOT NULL
);

CREATE TABLE address (
    address_id SERIAL PRIMARY KEY,
    student_id INT UNIQUE REFERENCES student(student_id) ON DELETE CASCADE,
    city VARCHAR(50),
    state VARCHAR(50),
    pincode VARCHAR(10)
);

CREATE TABLE course (
    course_id SERIAL PRIMARY KEY,
    course_name VARCHAR(50) NOT NULL UNIQUE,
    fees NUMERIC(10,2)
);

CREATE TABLE enrollment (
    student_id INT REFERENCES student(student_id) ON DELETE CASCADE,
    course_id INT REFERENCES course(course_id) ON DELETE CASCADE,
    PRIMARY KEY (student_id, course_id)
);


SELECT * FROM student;

SELECT * FROM course;

SELECT * FROM address;

-- This removes all rows (data) from the listed tables:
TRUNCATE TABLE enrollment, address, student, course RESTART IDENTITY CASCADE;
