/* ============================================================
   TABLE CREATION
============================================================ */

-- Category
CREATE TABLE Category (
    category_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    category_name VARCHAR(100) UNIQUE NOT NULL
);

-- Student
CREATE TABLE Student (
    student_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15),
    date_of_birth DATE,
    registration_date DATE DEFAULT CURRENT_DATE
);

-- Instructor
CREATE TABLE Instructor (
    instructor_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    expertise VARCHAR(100),
    experience_years INT CHECK (experience_years >= 0)
);

-- Course
CREATE TABLE Course (
    course_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    description TEXT,
    price NUMERIC(10,2) CHECK (price > 0),
    duration_hours INT,
    category_id INT NOT NULL 
        REFERENCES Category(category_id) ON DELETE RESTRICT,
    instructor_id INT NOT NULL 
        REFERENCES Instructor(instructor_id) ON DELETE RESTRICT
);

-- Enrollment
CREATE TABLE Enrollment (
    enrollment_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    student_id INT NOT NULL 
        REFERENCES Student(student_id) ON DELETE CASCADE,
    course_id INT NOT NULL 
        REFERENCES Course(course_id) ON DELETE CASCADE,
    enrollment_date DATE DEFAULT CURRENT_DATE,
    status VARCHAR(20) CHECK(status IN('active','completed','dropped')),
    UNIQUE(student_id, course_id)
);

-- Payment
CREATE TABLE Payment (
    payment_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    enrollment_id INT NOT NULL 
        REFERENCES Enrollment(enrollment_id) ON DELETE CASCADE,
    amount NUMERIC(10,2) CHECK(amount > 0),
    payment_date DATE DEFAULT CURRENT_DATE,
    payment_method VARCHAR(50),
    transaction_reference VARCHAR(50) UNIQUE
);


-- Assignment
CREATE TABLE Assignment (
    assignment_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    course_id INT NOT NULL 
        REFERENCES Course(course_id) ON DELETE CASCADE,
    title VARCHAR(150) NOT NULL,
    max_marks INT CHECK (max_marks > 0),
    due_date DATE
);

-- Review
CREATE TABLE Review (
    review_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    enrollment_id INT NOT NULL 
        REFERENCES Enrollment(enrollment_id) ON DELETE CASCADE,
    rating INT CHECK (rating BETWEEN 1 AND 5),
    comment TEXT,
    review_date DATE DEFAULT CURRENT_DATE,
    UNIQUE(enrollment_id)
);


/* ============================================================
   INSERT DATA
============================================================ */

-- Category
INSERT INTO Category (category_name) VALUES
	('Programming'),
	('Data Science'),
	('Digital Marketing'),
	('Finance'),
	('UI/UX Design');


-- Instructor
INSERT INTO Instructor (full_name, email, expertise, experience_years) VALUES
	('Rajesh Kumar', 'rajesh.kumar@gmail.com', 'Java & Backend', 10),
	('Priya Mehta', 'priya.mehta@gmail.com', 'Machine Learning', 7),
	('Vikram Desai', 'vikram.desai@gmail.com', 'Digital Marketing', 9),
	('Neha Kapoor', 'neha.kapoor@gmail.com', 'Finance & Accounting', 8),
	('Sandeep Rao', 'sandeep.rao@gmail.com', 'UI/UX & Design', 6);


-- Course
INSERT INTO Course 
	(title, description, price, duration_hours, category_id, instructor_id) 
VALUES

	-- Programming (Category 1)
	('Java Basics', 'Core Java fundamentals', 5000, 40, 1, 1),
	('Spring Boot Microservices', 'Advanced backend development', 7500, 60, 1, 1),
	('Data Structures in Java', 'DSA using Java', 6500, 50, 1, 1),

	-- Data Science (Category 2)
	('Python for Data Science', 'Python, Pandas, Numpy', 8000, 70, 2, 2),
	('Machine Learning Masterclass', 'ML algorithms & projects', 9000, 80, 2, 2),

	-- Digital Marketing (Category 3)
	('SEO & Social Media Marketing', 'Complete marketing course', 4000, 35, 3, 3),
	('Google Ads & Analytics', 'Paid ads & tracking', 4500, 30, 3, 3),

	-- Finance (Category 4)
	('Financial Accounting', 'Accounting basics', 6000, 45, 4, 4),
	('GST & Taxation', 'Indian taxation system', 5500, 40, 4, 4),

	-- UI/UX Design (Category 5)
	('UI/UX Masterclass', 'Design thinking & Figma', 5500, 50, 5, 5),
	('Advanced Figma & Prototyping', 'Interactive design systems', 6500, 55, 5, 5);


-- Student
INSERT INTO Student (full_name, email, phone, date_of_birth) VALUES
	('Aarav Sharma', 'aarav.sharma@gmail.com', '9876543210', '2000-05-14'),
	('Ishita Verma', 'ishita.verma@gmail.com', '9876501234', '1999-08-22'),
	('Rohan Patel', 'rohan.patel@gmail.com', '9812345678', '2001-02-10'),
	('Sneha Reddy', 'sneha.reddy@gmail.com', '9823456789', '1998-12-01'),
	('Aditya Singh', 'aditya.singh@gmail.com', '9898765432', '2000-07-19');


-- Enrollment
INSERT INTO Enrollment (student_id, course_id, status) VALUES

-- Aarav
(1, 1, 'active'),
(1, 2, 'active'),

-- Ishita
(2, 4, 'active'),
(2, 11, 'completed'),

-- Rohan
(3, 1, 'completed'),
(3, 4, 'active'),

-- Sneha
(4, 6, 'active'),
(4, 8, 'active'),

-- Aditya
(5, 2, 'active'),
(5, 10, 'active');


-- Payment
INSERT INTO Payment (enrollment_id, amount, payment_method, transaction_reference) VALUES
	(1, 5000, 'UPI', 'TXN5001'),
	(2, 7500, 'Credit Card', 'TXN5002'),
	(3, 8000, 'Net Banking', 'TXN5003'),
	(4, 6500, 'UPI', 'TXN5004'),
	(5, 5000, 'Debit Card', 'TXN5005'),
	(6, 8000, 'Credit Card', 'TXN5006'),
	(7, 4000, 'UPI', 'TXN5007'),
	(8, 6000, 'Net Banking', 'TXN5008'),
	(9, 7500, 'Credit Card', 'TXN5009'),
	(10, 5500, 'UPI', 'TXN5010');


-- Assignment
INSERT INTO Assignment (course_id, title, max_marks, due_date) VALUES
	(1, 'Java Basics Test', 100, '2026-03-10'),
	(1, 'OOP Assignment', 100, '2026-03-20'),
	(2, 'Spring Boot Project', 100, '2026-04-01'),
	(4, 'ML Mini Project', 100, '2026-03-25'),
	(6, 'SEO Campaign Plan', 50, '2026-03-15'),
	(8, 'Balance Sheet Project', 100, '2026-03-30'),
	(10, 'Figma Design Project', 100, '2026-04-05');


-- Review
INSERT INTO Review (enrollment_id, rating, comment) VALUES
	(1, 5, 'Excellent Java course'),
	(2, 4, 'Spring Boot practical sessions good'),
	(3, 5, 'ML course very informative'),
	(4, 5, 'UI/UX very creative'),
	(5, 4, 'Java concepts explained well'),
	(6, 5, 'Python ML projects amazing'),
	(7, 4, 'SEO techniques useful'),
	(8, 5, 'Accounting simplified'),
	(9, 4, 'Backend concepts clear'),
	(10, 5, 'Figma sessions very practical');


/* ============================================================
   DISPLAY TABLE DATA
============================================================ */

SELECT * FROM Category;

SELECT * FROM Student;

SELECT * FROM Instructor;

SELECT * FROM Course;

SELECT * FROM Enrollment;

SELECT * FROM Payment;

SELECT * FROM Assignment;

SELECT * FROM Review;


/* ============================================================
   REPORTING & ANALYTICAL QUERIES
============================================================ */

-- 1.) Total Revenue Per Course
SELECT c.title,
       SUM(p.amount) AS total_revenue
FROM Course c
JOIN Enrollment e ON c.course_id = e.course_id
JOIN Payment p ON e.enrollment_id = p.enrollment_id
GROUP BY c.title
ORDER BY total_revenue DESC;

-- 2.) Students Per Category
SELECT cat.category_name,
       COUNT(DISTINCT e.student_id) AS total_students
FROM Category cat
JOIN Course c ON cat.category_id = c.category_id
JOIN Enrollment e ON c.course_id = e.course_id
GROUP BY cat.category_name;

-- 3.) Instructor Course Count
SELECT i.full_name,
       COUNT(c.course_id) AS total_courses
FROM Instructor i
LEFT JOIN Course c ON i.instructor_id = c.instructor_id
GROUP BY i.full_name;

-- 4.) Courses With Highest Rating
SELECT c.title,
       AVG(r.rating) AS avg_rating
FROM Course c
JOIN Enrollment e ON c.course_id = e.course_id
JOIN Review r ON e.enrollment_id = r.enrollment_id
GROUP BY c.title
ORDER BY avg_rating DESC
LIMIT 1;

-- 5.) Students Enrolled in More Than 2 Courses
SELECT s.full_name,
       COUNT(e.course_id) AS total_courses
FROM Student s
JOIN Enrollment e ON s.student_id = e.student_id
GROUP BY s.full_name
HAVING COUNT(e.course_id) > 2;

-- 6.) Active Enrollments
SELECT s.full_name, c.title
FROM Enrollment e
JOIN Student s ON e.student_id = s.student_id
JOIN Course c ON e.course_id = c.course_id
WHERE e.status = 'active';

-- 7.) Completed Courses Per Student
SELECT s.full_name,
       COUNT(*) AS completed_courses
FROM Enrollment e
JOIN Student s ON e.student_id = s.student_id
WHERE e.status = 'completed'
GROUP BY s.full_name;

-- 8.) Average Rating Per Course
SELECT c.title,
       ROUND(AVG(r.rating),2) AS average_rating
FROM Course c
JOIN Enrollment e ON c.course_id = e.course_id
JOIN Review r ON e.enrollment_id = r.enrollment_id
GROUP BY c.title;








/*

✅ PART A – ER DIAGRAM (Explanation Format)

🔹 Entities & Primary Keys

| Entity     | Primary Key   |
| ---------- | ------------- |
| Category   | category_id   |
| Student    | student_id    |
| Instructor | instructor_id |
| Course     | course_id     |
| Enrollment | enrollment_id |
| Payment    | payment_id    |
| Assignment | assignment_id |
| Review     | review_id     |

---

🔹 Foreign Keys

| Table      | Foreign Key   | References                |
| ---------- | ------------- | ------------------------- |
| Course     | category_id   | Category(category_id)     |
| Course     | instructor_id | Instructor(instructor_id) |
| Enrollment | student_id    | Student(student_id)       |
| Enrollment | course_id     | Course(course_id)         |
| Payment    | enrollment_id | Enrollment(enrollment_id) |
| Assignment | course_id     | Course(course_id)         |
| Review     | enrollment_id | Enrollment(enrollment_id) |

---

🔹 Relationships

| Relationship         | Type                          |
| -------------------- | ----------------------------- |
| Category → Course    | 1 to Many                     |
| Instructor → Course  | 1 to Many                     |
| Student → Enrollment | 1 to Many                     |
| Course → Enrollment  | 1 to Many                     |
| Enrollment → Payment | 1 to Many                     |
| Course → Assignment  | 1 to Many                     |
| Enrollment → Review  | 1 to 1                        |
| Student ↔ Course     | Many to Many (via Enrollment) |

---

✅ PART B – NORMALIZATION

---

🔹 1️⃣ UNF (Unnormalized Form)

If stored in one table:

```
StudentID, StudentName, CourseTitle, InstructorName,
CategoryName, PaymentAmount, AssignmentTitle, Rating
```

Problems:

* Repeating groups
* Multiple payments in same row
* Multiple assignments in same row

---

🔹 2️⃣ 1NF (Remove Repeating Groups)

* Separate Payments
* Separate Assignments
* Separate Reviews

Now atomic values exist.

---

🔹 3️⃣ 2NF (Remove Partial Dependency)

Enrollment table initially might have:

```
(student_id, course_id, student_name)
```

Student name depends only on student_id
Removed to Student table.

✔ Partial dependency removed.

---

🔹 4️⃣ 3NF (Remove Transitive Dependency)

Example:

```
Course → category_id → category_name
```

category_name depends on category_id
So moved to Category table.

✔ Transitive dependency removed.

---

✅ Final Result: Database is in 3NF

No:

* Partial dependency
* Transitive dependency
* Redundant data

---

✅ PART C – TABLE CREATION

✔ Already completed perfectly using:

* PRIMARY KEY
* FOREIGN KEY
* UNIQUE
* CHECK
* DEFAULT
* ON DELETE CASCADE
* ON DELETE RESTRICT


---

*/