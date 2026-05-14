CREATE DATABASE function_sql;
USE function_sql;
CREATE TABLE student_performance(
student_id INT PRIMARY KEY,
name VARCHAR(50),
course VARCHAR(30),
score INT,
attendance INT,
mentor VARCHAR(50),
join_date DATE,
city VARCHAR(50)
);
INSERT INTO student_performance
(student_id,name,course,score,attendance,mentor,
join_date,city)
VALUES
(101,'Aarav Mehta','Data Science',88,92,'Dr.Sharma',
'2023-06-12','Mumbai'),
(102,'Riya Singh','Data Science',76,85,'Dr.Sharma',
'2023-07-01','Delhi'),
(103,'Kabir Khanna','Python',91,96,'Ms.Nair',
'2023-06-20','Mumbai'),
(104,'Tanvi patel','Sql',84,89,'Mr.Iyer','2023-05-30',
'Bengluru'),
(105,'Ayesha Khan','python',67,81,'Ms.Nair',
'2023-07-10','Hyderabad'),
(106,'Dev Sharma','Sql',73,78,'Ms.Iyer','2023-05-28',
'pune'),
(107,'Arjun Verma','Tableau',95,98,'Ms.kapoor',
'2023-06-15','Delhi'),
(108,'Meera pillai','Tableau',82,87,'Ms.kapoor',
'2023-06-18','kochi'),
(109,'Nikhil Rao','Data Science',79,82,'Dr.sharma',
'2023-07-05','Chennai'),
(110,'Priya Desai','Sql',92,94,'Ms.iyer','2023-05-27',
'Bengaluru'),
(111,'Sidhartha jain','python',85,90,'Ms.Nair',
'2023-07-02','Mumbai'),
(112,'Sneha Kulkarni','Tableau',74,83,'Ms.kapoor',
'2023-06-10','pune'),
(113,'Rohan gupta','Sql',89,91,'Mr.Iyer','2023-05-25',
'Delhi'),
(114,'Ishita joshi','Data Science',93,97,'Dr.Sharma',
'2023-06-25','Bengluru'),
(115,'Yuvraj Rao','python',71,84,'Ms.Nair',
'2023-07-12','Hyderabad');
SELECT*FROM student_performance;
-- Q1:Create a ranking of students based on score 
-- (highest first)
SELECT name,score,RANK()OVER(ORDER BY score DESC)
AS student_rank FROM student_performance;
-- Q2:show each students score and the previous 
-- students score(based on score order)
SELECT name,score,LAG(score) OVER (ORDER BY score DESC)
AS previuos_score FROM student_performance;
-- Q3:Covert all student names to upper case and 
-- extract the month name from join_date
SELECT UPPER(name) AS uppercase_name,
join_date,MONTHNAME(join_date) AS month_name
FROM student_performance;
-- Q4:Show each students name and the next students 
-- attendance(ordered by attendance)
SELECT name,attendance,LEAD(attendance) OVER
(ORDER BY attendance)AS next_attendance
FROM student_performance;
-- Q5:Display student names padded with * to make 
-- total length 20 characters
SELECT name,LPAD(name,20,'*')AS padded_name
FROM student_performance;
-- Q6:Find the difference between highest and lowest
-- score in each course
SELECT course,
MAX(score) AS highest_score,
MIN(score) AS lowest_score,
MAX(score)-MIN(score) AS score_difference
FROM student_performance
GROUP BY course;
-- Q7:Show student whose name start with 'A' or end
-- with 'a'
SELECT name
FROM student_performance
WHERE name LIKE 'A%'
OR name LIKE '%a';
-- Q8:Display student names with their score category
-- Excellent/good/Average
SELECT name,score,
CASE
WHEN score >= 90 THEN 'Excellent'
WHEN score >= 75 THEN 'Good'
ELSE 'Average'
END AS score_category
FROM student_performance;
-- Q9:Find the average attendance percentage per
-- mentor
SELECT mentor,
AVG(attendance) AS average_attendance
FROM student_performance
GROUP BY mentor;
-- Q10:Show student names and the length of their 
-- names
SELECT name,
LENGTH(name) AS name_length
FROM student_performance;






















