CREATE DATABASE Elearning_db;
USE Elearning_db;

CREATE TABLE Learners ( 
learner_id INT PRIMARY KEY, full_name VARCHAR(50), country VARCHAR(50));

CREATE TABLE Courses (
course_id INT PRIMARY KEY AUTO_INCREMENT , course_name VARCHAR (20) , category VARCHAR(20) , unit_price DECIMAL (10,2));

CREATE TABLE Purchases (
purchase_id INT, learner_id INT ,course_id INT, quantity INT, purchase_date DATE, 
FOREIGN KEY (learner_id) REFERENCES Learners(learner_id),
FOREIGN KEY (Course_id) REFERENCES courses(course_id));

INSERT INTO Learners ( learner_id , full_name , country) VALUES
(1,'Krishi','Germany'),(2,'Ashwath','Spain'),(3,'Anirudh','London'),(4,'Ananya','Italy'),(5,'Aarav','Switzerland');

INSERT INTO Courses (Course_id,Course_name, Category, unit_price) VALUES
(101,'Python','Programming',5000.00),
(102,'Excel ','Beginner', 2500.00),
(103,'FSD',  'Programming', 12000.00),
(104,'UI/UX Design', 'Design', 6000.00),
(105,'Digital Marketing', 'Business', 7500.00);

INSERT INTO purchases (purchase_id, learner_id, course_id, quantity, purchase_date) VALUES
(1, 1, 102, 1, '2026-01-10'),
(2, 1, 101, 2, '2026-01-15'),
(3, 2, 103, 1, '2026-02-05'),
(4, 3, 102, 1, '2026-02-18'),
(5, 3, 104, 1, '2026-03-02'),
(6, 4, 101, 3, '2026-03-12'),
(7, 5, 103, 1, '2026-03-20'),
(8, 2, 102, 1, '2026-04-01');

select l.full_name AS LEARNERS_NAME,  c.course_name AS COURSE  , c.category AS COURSE_CATEGORY , 
FORMAT(c.unit_price * p.quantity , 2) AS TOTAL_AMOUNT ,purchase_date AS PURCHASE_DATE FROM purchases p INNER JOIN
courses c ON p.course_id = c.course_id 
INNER JOIN learners l ON l.learner_id = p.learner_id
ORDER BY(c.unit_price * p.quantity ) DESC , p.Purchase_date ASC  ;

select l.full_name AS LEARNERS_NAME,  c.course_name AS COURSE  , c.category AS COURSE_CATEGORY , 
FORMAT(c.unit_price * p.quantity , 2) AS TOTAL_AMOUNT ,purchase_date AS PURCHASE_DATE FROM purchases p LEFT JOIN
courses c ON p.course_id = c.course_id 
LEFT JOIN learners l ON l.learner_id = p.learner_id
ORDER BY(c.unit_price * p.quantity ) DESC , p.Purchase_date ASC ;

select l.full_name AS LEARNERS_NAME,  c.course_name AS COURSE  , c.category AS COURSE_CATEGORY , 
FORMAT(c.unit_price * p.quantity , 2) AS TOTAL_AMOUNT ,purchase_date AS PURCHASE_DATE FROM purchases p RIGHT JOIN
courses c ON p.course_id = c.course_id 
RIGHT JOIN learners l ON l.learner_id = p.learner_id
ORDER BY(c.unit_price * p.quantity ) DESC , p.Purchase_date ASC ;

Select l.full_name LEARNERS_NAME , l.country LEARNERS_COUNTRY , FORMAT(SUM(c.unit_price * p.quantity), 2) TOTAL_SPENDING
FROM purchases p JOIN  courses c ON p.course_id = c.course_id 
JOIN learners l ON p.learner_id = l.learner_id
GROUP BY l.full_name,l.country
ORDER BY SUM(c.unit_price * p.quantity) DESC;

SELECT c.course_id COURSE_ID, c.course_name COURSE_NAME , SUM(p.quantity) TOTAL_QUANTITY FROM purchases p JOIN Courses c
ON p.course_id = c.course_id 
GROUP BY c.course_id,c.course_name
ORDER BY SUM(p.quantity) DESC
LIMIT 3;

SELECT c.category COURSE_CATEGORY , FORMAT(SUM(c.unit_price*p.quantity),2) TOTAL_REVENUE ,
COUNT(DISTINCT p.learner_id) UNIQUE_LEARNERS FROM Purchases p JOIN courses c ON p.course_id = c.course_id 
GROUP BY c.category 
ORDER BY SUM(c.unit_price * p.quantity) DESC;

SELECT l.learner_id LEARNER_ID , l.full_name LEARNER_NAME ,COUNT(DISTINCT c.category) CATEGORY_COUNT
FROM learners l JOIN Purchases p ON p.learner_id = l.learner_id
JOIN courses c ON p.course_id = c.course_id 
GROUP BY l.learner_id , l.full_name
HAVING COUNT(DISTINCT c.category)>1;
 
 SELECT c.course_id COURSE_ID, c.course_name COURSE_NAME,c.category,c.unit_price PRICE
 FROM COURSES c  LEFT JOIN purchases P oN p.course_id = c.course_id 
 WHERE p.purchase_id IS NULL;

USE elearning_db;

select l.full_name LEARNERS_NAME , FORMAT(SUM(c.unit_price* p.quantity),2)  TOTAL_SPENDING
FROM learners l JOIN purchases p ON p.learner_id = l.learner_id
JOIN courses c ON p.course_id = c.course_id 
GROUP BY l.learner_id,l.full_name 
HAVING SUM(c.unit_price* p.quantity) >
(SELECT SUM(c.unit_price* p.quantity)/ COUNT(DISTINCT p.learner_id) FROM purchases p
JOIN courses c ON p.course_id = c.course_id )
ORDER BY SUM(c.unit_price* p.quantity) DESC;

SELECT COURSE_NAME COURSE, CATEGORY, FORMAT(unit_PRICE,2) PRICE 
FROM courses  WHERE unit_price > ANY (select unit_price FROM courses WHERE category = 'beginner');
       
SELECT l.full_name LEARNERS_NAME , l.country COUNTRY , FORMAT(SUM(c.unit_price*p.quantity),2) TOTAL_SPENDING
FROM learners l JOIN purchases p ON l.learner_id = p.learner_id
JOIN courses c ON c.course_id=p.course_id
GROUP BY l.learner_id,l.full_name,l.country 
HAVING SUM(c.unit_price*p.quantity)>
(SELECT SUM(c.unit_price*p.quantity)/COUNT(DISTINCT p.learner_id)
FROM learners l JOIN purchases p ON l.learner_id = p.learner_id
JOIN courses c  ON p.course_id = c.course_id
WHERE l.country=l.country);

WITH learner_spending AS (SELECT l.full_name , SUM(c.unit_price*p.quantity) TOTAL_SPENT
FROM learners l JOIN Purchases p ON l.learner_id = p.learner_id
JOIN courses c ON c.course_id=p.course_id
GROUP BY l.learner_id,l.full_name)
select full_name LEARNERS_NAME , FORMAT(TOTAL_SPENT,2) TOTAL_SPENDING
FROM learner_Spending 
WHERE total_Spent > 10000
ORDER BY total_spent DESC;

WITH learner_spending AS (SELECT l.full_name , SUM(c.unit_price*p.quantity) TOTAL_SPENT
FROM learners l JOIN Purchases p ON l.learner_id = p.learner_id
JOIN courses c ON c.course_id=p.course_id
GROUP BY l.learner_id,l.full_name)
select full_name LEARNERS_NAME , FORMAT(TOTAL_SPENT,2) TOTAL_SPENDING,
CASE WHEN TOTAL_SPENT >15000 THEN  "HIGH VALUE"
	WHEN TOTAL_SPENT BETWEEN 8000 AND 15000 THEN "MEDIUM VALUE"
    WHEN TOTAL_SPENT < 8000 THEN "LOW VALUE"
    ELSE "VERY LOW VALUE"
    END LEARNER_SEGMENT
 FROM learner_spending
 ORDER BY TOTAL_SPENT DESC;
 
SELECT c.course_name COURSES ,c.category CATEGORY, COUNT(p.purchase_id) NO_OF_PURCHASES,
COALESCE(SUM(p.quantity),0) TOTAL_QTY_PURCHASED 
FROM courses c LEFT JOIN purchases p ON c.course_id = p.course_id
GROUP BY c.course_id, c.course_name, c.category
ORDER BY  TOTAL_QTY_PURCHASED DESC;

CREATE OR REPLACE VIEW CATEGORY_PERFORMANCE_VIEW AS
(select c.category CATEGORY , SUM(c.unit_price * p.quantity) TOTAL_REVENUE, COUNT(P.purchase_id) NO_OF_PURCHASES,
ROUND(AVG(c.unit_price * p.quantity),2) AVERAGE_REVENUE_PER_PURCHASE FROM courses c JOIN purchases p ON c.course_id = p.course_id
GROUP BY c.category);
SELECT * FROM CATEGORY_PERFORMANCE_VIEW ;



 








 
 

















