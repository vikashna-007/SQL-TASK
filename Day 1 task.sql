CREATE DATABASE Day2_Practice;
USE Day2_Practice;

CREATE TABLE Students (
    RollNo INT,
    Name VARCHAR(50),
    Age INT,
    Department VARCHAR(30),
    Marks INT
);

INSERT INTO Students VALUES
(101, 'Arun', 18, 'CSE', 85),
(102, 'Priya', 19, 'ECE', 92),
(103, 'Kavin', 18, 'IT', 76),
(104, 'Divya', 20, 'CSE', 88),
(105, 'Ravi', 19, 'ECE', 92);


SELECT * FROM Students;

select distinct department from students; 

select * from students order by age;

select name ,marks from students order by marks desc; 

select * from students  limit 3;

select name,age from students where age > 18;

select count(*),department from students group by department;

select department from students group by department having count(*) > 1;

select count(*) from students;

select sum(marks) from students;

select avg(marks) from students;

select max(marks) from students; 

select min(marks) from students; 

select max(marks) , min(marks) from students; 

CREATE TABLE Departments (
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(50)
);

CREATE TABLE StudentDetails (
    RollNo INT PRIMARY KEY,
    Name VARCHAR(50),
    DeptID INT,
    FOREIGN KEY (DeptID) REFERENCES Departments(DeptID)
);

insert into Departments values 
(1,"CSE"),
(2,"ECE"),
(3,"IT");

INSERT INTO StudentDetails VALUES
(101, 'Vikash', 1),
(102, 'Arun', 2),
(103, 'Kumar', 3);

INSERT INTO StudentDetails VALUES
(104, 'yokesh', 1);

INSERT INTO StudentDetails VALUES
(101, 'yokesh', 1);

INSERT INTO StudentDetails VALUES
(104, 'Raj', 5);

SELECT Department, AVG(Marks) AS Average_Marks
FROM Students
GROUP BY Department
HAVING AVG(Marks) > 80;


 


 