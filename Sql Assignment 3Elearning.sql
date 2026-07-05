CREATE DATABASE elearning;
USE elearning;
CREATE TABLE learners (
    learner_id INT PRIMARY KEY,
    full_name VARCHAR(25) NOT NULL,
    email VARCHAR(100) UNIQUE,
    country VARCHAR(50),
    registration_date DATE
);
SHOW TABLES;
CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(10,2)
);
SHOW TABLES;
CREATE TABLE purchases (
    purchase_id INT PRIMARY KEY,
    learner_id INT,
    course_id INT,
    purchase_date DATE,
    amount_paid DECIMAL(10,2),

    FOREIGN KEY (learner_id) REFERENCES learners(learner_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);
SHOW TABLES;
INSERT INTO learners
(learner_id, full_name, email, country, registration_date)
VALUES
(101,'Arun Kumar','arun@gmail.com','India','2024-01-10'),
(102,'Priya Sharma','priya@gmail.com','India','2024-01-15'),
(103,'Rahul Verma','rahul@gmail.com','India','2024-02-01'),
(104,'Sneha Iyer','sneha@gmail.com','India','2024-02-10'),
(105,'John Smith','john@gmail.com','USA','2024-03-05'),
(106,'Emily Davis','emily@gmail.com','UK','2024-03-20'),
(107,'Mohammed Ali','ali@gmail.com','UAE','2024-04-01'),
(108,'Sara Khan','sara@gmail.com','India','2024-04-15'),
(109,'David Lee','david@gmail.com','Singapore','2024-05-01'),
(110,'Ananya Rao','ananya@gmail.com','India','2024-05-20');
SELECT COUNT(*) FROM learners;
INSERT INTO courses
(course_id, course_name, category, price)
VALUES
(201,'SQL for Beginners','Database',2999),
(202,'Python Programming','Programming',3999),
(203,'Power BI Masterclass','Analytics',4999),
(204,'Excel Advanced','Productivity',1999),
(205,'Java Fundamentals','Programming',3499);
SELECT COUNT(*) FROM courses;
INSERT INTO purchases
(purchase_id, learner_id, course_id, purchase_date, amount_paid)
VALUES
(301,101,201,'2024-06-01',2999),
(302,101,202,'2024-06-03',3999),
(303,102,201,'2024-06-05',2999),
(304,102,203,'2024-06-07',4999),
(305,103,204,'2024-06-08',1999),
(306,104,205,'2024-06-10',3499),
(307,105,202,'2024-06-11',3999),
(308,106,203,'2024-06-12',4999),
(309,107,201,'2024-06-14',2999),
(310,108,205,'2024-06-15',3499),
(311,109,204,'2024-06-16',1999),
(312,110,203,'2024-06-18',4999),
(313,103,202,'2024-06-20',3999),
(314,104,201,'2024-06-22',2999),
(315,105,205,'2024-06-25',3499);
SELECT COUNT(*) FROM purchases;
SELECT
    l.full_name,
    c.course_name,
    p.purchase_date,
    p.amount_paid
FROM purchases p
INNER JOIN learners l
ON p.learner_id = l.learner_id
INNER JOIN courses c
ON p.course_id = c.course_id;
SELECT
    l.full_name,
    c.course_name
FROM learners l
LEFT JOIN purchases p
ON l.learner_id = p.learner_id
LEFT JOIN courses c
ON p.course_id = c.course_id;
SELECT
    l.full_name,
    c.course_name
FROM learners l
RIGHT JOIN purchases p
ON l.learner_id = p.learner_id
RIGHT JOIN courses c
ON p.course_id = c.course_id;
SELECT
    l.full_name,
    c.course_name
FROM learners l
CROSS JOIN courses c;
SELECT SUM(amount_paid) AS Total_Revenue
FROM purchases;
SELECT AVG(price) AS Average_Price
FROM courses;
SELECT MAX(price) AS Highest_Price
FROM courses;
SELECT MIN(price) AS Lowest_Price
FROM courses;
SELECT COUNT(*) AS Total_Purchases
FROM purchases;
SELECT
    c.course_name,
    COUNT(*) AS Total_Purchases
FROM purchases p
JOIN courses c
ON p.course_id = c.course_id
GROUP BY c.course_name;
SELECT
    c.course_name,
    SUM(p.amount_paid) AS Total_Revenue
FROM purchases p
JOIN courses c
ON p.course_id = c.course_id
GROUP BY c.course_name;
SELECT
    c.course_name,
    COUNT(*) AS Total_Purchases
FROM purchases p
JOIN courses c
ON p.course_id = c.course_id
GROUP BY c.course_name
HAVING COUNT(*) > 2;
SELECT full_name
FROM learners
WHERE learner_id IN (
    SELECT learner_id
    FROM purchases
    WHERE course_id = (
        SELECT course_id
        FROM courses
        WHERE price = (SELECT MAX(price) FROM courses)
    )
);
SELECT course_name, price
FROM courses
WHERE price > (
    SELECT AVG(price)
    FROM courses
);
SELECT
    course_name,
    price,
    RANK() OVER (ORDER BY price DESC) AS Price_Rank
FROM courses;

SELECT
    course_name,
    price,
    DENSE_RANK() OVER (ORDER BY price DESC) AS Dense_Salary_Rank
FROM courses;
SELECT
    purchase_id,
    amount_paid,
    SUM(amount_paid) OVER (ORDER BY purchase_id) AS Running_Total
FROM purchases;