/* Student Database: Creating a Table with a UNIQUE Constraint in MySQL */


CREATE DATABASE S_D;

USE S_D;
 CREATE TABLE Student(
student_id INT,
 name VARCHAR(50),
 email VARCHAR(100) UNIQUE
 );
 INSERT INTO Student
 VALUES
(101,'SRI','sree@gmail.com');
INSERT INTO Student
VALUES
(102,'PRIYA','priya@gmail.com');


/*Company Database Management: Department and Employee Tables Using MySQL*/



CREATE DATABASE Company_DB;

USE  Company_DB;

 CREATE TABLE Department(
dept_id INT PRIMARY KEY,
 dept_name  VARCHAR(50),
 location VARCHAR(50)
 );

 INSERT INTO Department VALUES
 (1,'IT','Bangalore'),
 (2,'HR','Hyderabad'),
 (3,'Finance','Chennai'),
 (4,'Marketing','Mumbai'),
 (5,'Sales','Delhi');

 CREATE TABLE Employee(
 emp_id INT PRIMARY KEY,
 emp_name VARCHAR(50),
 salary DECIMAL(10,2),
 age INT,
 dept_id INT,
 manager_id INT,
 city VARCHAR(50),
 FOREIGN KEY(dept_id)REFERENCES Department(dept_id)
 );

 INSERT INTO Employee
  VALUES
 (101, 'Bijili', 60000, 25, 1, NULL, 'Bangalore'),
 (102, 'likki', 75000, 28, 1, 101, 'Bangalore'),
 (103, 'kavi', 45000, 24, 2, 101, 'Hyderabad'),
 (104, 'Sneha', 90000, 30, 3, NULL, 'Chennai'),
 (105, 'Aki', 55000, 26, 2, 103, 'Hyderabad'),
 (106, 'Mouni', 80000, 29, 3, 104, 'Chennai'),
 (107, 'Vijay', 40000, 23, 4, NULL, 'Mumbai'),
 (108, 'Abhi', 95000, 32, 1, 102, 'Bangalore'),
 (109, 'pooj', 50000, 27, 5, NULL, 'Delhi'),
 (110, 'chandu', 70000, 28, 5, 109, 'Delhi');

/*GROUP BY*/

 SELECT dept_id,COUNT(*)AS total_employees
 FROM Employee
 GROUP BY dept_id

/*HAVING*/

HAVING COUNT(*) > 2;

/*ORDER BY_ASC*/

 SELECT*
 FROM Employee
 ORDER BY salary ASC;

/*ORDER BY_DESC*/

 SELECT*
 FROM Employee
ORDER BY salary DESC;

/*DISTINCT*/

 SELECT DISTINCT city
 FROM Employee;

/*CASE STATEMENT*/

 SELECT emp_name,salary,
CASE
WHEN salary>=80000 THEN 'High Salary'
 WHEN salary>=50000 THEN 'Medium Salary'
 ELSE 'Low Salary'
 END AS salary_category
FROM Employee;

/*LIMIT*/

 SELECT emp_name,salary
FROM Employee
ORDER BY salary DESC
LIMIT 3;

/*AGREGATE FUNCTIONS*/

 SELECT
 COUNT(*) AS total_employees,
SUM(salary) AS total_salary,
 AVG(salary) AS average_salary,
 MAX(salary) AS highest_salary,
MIN(salary) AS lowest_salary
 FROM Employee;

/* ROW_NUMBER() FUNCTION */

 SELECT
emp_name,
 salary,
 ROW_NUMBER() OVER(ORDER BY  salary DESC)AS row_num
FROM Employee;

/* RANK() FUNCTION*/

 SELECT
 emp_name,
 salary,
 RANK()OVER(ORDER BY salary ASC)AS salary_rank
 FROM Employee;

/* PARTITION BY    */

 USE Company_DB;

SELECT
 emp_name,
 dept_id,
 salary,
 RANK() OVER(
 PARTITION BY dept_id
 ORDER BY salary DESC
 )AS dept_rank
 FROM Employee;

/*INNER JOIN*/

 SELECT
 e.emp_id,
 e.emp_name,
 d.dept_name
 FROM Employee e
 INNER JOIN Department d
 ON e.dept_id=d.dept_id;

/*LEFT JOIN*/

SELECT
e.emp_name,
d.dept_name
FROM Employee e
LEFT JOIN Department d
ON e.dept_id=d.dept_id;



/* Student Database: Creating a Table with a NOT NULL Constraint in MySQL */






CREATE DATABASE Student_data;

USE Student_data;

CREATE TABLE Student(
student_id INT,
name VARCHAR(50) NOT NULL,
age INT
);

INSERT INTO Student
VALUES(101,'Sri',20);

INSERT INTO Student
VALUES(102,'POOJ',22);




/* College Management System: Student, Course and Enrollment Database Using MySQL Constraints */





CREATE DATABASE SVPCET;

USE SVPCET;

CREATE TABLE Department(
dept_id INT PRIMARY KEY,
dept_name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE Student(
student_id INT PRIMARY KEY,
student_name VARCHAR(50) NOT NULL,
age INT CHECK(age>=17),
email VARCHAR(100) UNIQUE,
dept_id INT,
FOREIGN KEY(dept_id)
REFERENCES Department(dept_id)
);

CREATE TABLE Course(
course_id INT PRIMARY KEY,
course_name VARCHAR(50)NOT NULL,
fee DECIMAL(10,2) DEFAULT 0
);

CREATE TABLE Enrollment(
enrollment_id INT PRIMARY KEY,
student_id INT,
course_id INT,
enrollment_date DATE DEFAULT(CURRENT_DATE),

FOREIGN KEY(student_id)
REFERENCES Student(student_id),

FOREIGN KEY(course_id)
REFERENCES Course(course_id),

UNIQUE(student_id,course_id)
);
