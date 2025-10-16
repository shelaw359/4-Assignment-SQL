
-- JION AND SUBQUERRIES
-- Create Database
CREATE DATABASE schooldb;
USE schooldb;

-- Table: students
CREATE TABLE students (
  id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(50),
  course_id INT,
  marks INT
);

INSERT INTO students (name, course_id, marks) VALUES
('Asha Gale', 1, 85),
('Isaac Miles', 2, 92),
('Sarah Kim', 3, 78),
('Brian Otieno', NULL, 67);

-- Table: courses
CREATE TABLE courses (
  id INT PRIMARY KEY AUTO_INCREMENT,
  title VARCHAR(50)
);

INSERT INTO courses (title) VALUES
('Database Systems'),
('Web Development'),
('Networking'),
('Data Structures');

-- Table: fees
CREATE TABLE fees (
  id INT PRIMARY KEY AUTO_INCREMENT,
  student_id INT,
  amount DECIMAL(10,2),
  FOREIGN KEY (student_id) REFERENCES students(id)
);

INSERT INTO fees (student_id, amount) VALUES
(1, 6000),
(2, 4500),
(3, 7000);

-- Table: attendance
CREATE TABLE attendance (
  id INT PRIMARY KEY AUTO_INCREMENT,
  student_id INT,
  status VARCHAR(10),
  FOREIGN KEY (student_id) REFERENCES students(id)
);

INSERT INTO attendance (student_id, status) VALUES
(1, 'Present'),
(2, 'Absent'),
(3, 'Present'),
(4, 'Absent');

-- Sample JOIN queries
SELECT students.name, courses.title
FROM students
INNER JOIN courses ON students.course_id = courses.id;

SELECT students.name, courses.title
FROM students
LEFT JOIN courses ON students.course_id = courses.id;

SELECT students.name, courses.title
FROM students
RIGHT JOIN courses ON students.course_id = courses.id;

SELECT students.name, courses.title
FROM students
FULL JOIN courses ON students.course_id = courses.id;

-- Sample Subquery
SELECT name FROM students
WHERE id IN (SELECT student_id FROM fees WHERE amount > 5000);

SELECT name FROM students
WHERE marks = (SELECT MAX(marks) FROM students);

SELECT name FROM students
WHERE id IN (SELECT student_id FROM attendance WHERE status = 'Absent');

SELECT name FROM students s
WHERE marks > (
  SELECT AVG(marks)
  FROM students
  WHERE course_id = s.course_id
);




-- USER_DEFINED FUNCTIONS(UDFs)
CREATE DATABASE KPCCompany;
USE KPCCompany

CREATE TABLE Employee (
    EmployeeID INT PRIMARY KEY IDENTITY(1,1),
    FirstName NVARCHAR(50),
    LastName NVARCHAR(50),
    Department NVARCHAR(50),
    Salary DECIMAL(10,2),
    BankAccount NVARCHAR(30)
);

INSERT INTO Employee (FirstName, LastName, Department, Salary, BankAccount)
VALUES 
('Alice', 'Wanjiku', 'IT', 85000.00, '9810'),
('Brian', 'Otieno', 'HR', 65000.00, '5910'),
('Cynthia', 'Mwangi', 'Finance', 90000.00, '4756');

SELECT* FROM Employee;

CREATE FUNCTION fn_GetFirstName
(@FirstName VARCHAR(50), @Department VARCHAR(50))
RETURNS VARCHAR(100)
AS
BEGIN
    RETURN @FirstName + ' ' + @Department
END;

SELECT dbo.fn_GetFirstName('mile', 'HR') AS Department;


CREATE FUNCTION fn_GetEmployeesByDept(@Dept VARCHAR(50))
RETURNS TABLE
AS
RETURN (
    SELECT FirstName, LastName, Department, Salary
    FROM Employee
    WHERE Department = @Dept
);

SELECT * FROM dbo.fn_GetEmployeesByDept('IT');

CREATE FUNCTION fn_HighSalaryEmployees(@MinSalary DECIMAL)
RETURNS @Result TABLE (IdNo INT, FullName VARCHAR(100), Salary DECIMAL)
AS
BEGIN
    INSERT INTO @Result
    SELECT IdNo, FirstName + ' ' + LastName, Salary
    FROM Employee
    WHERE Salary > @MinSalary;

    RETURN;
END;
SELECT * FROM dbo.fn_HighSalaryEmployees(70000);


-- STORED PROCEDURES

CREATE DATABASE KPCCompany;
USE KPCCompany

CREATE TABLE Employee (
    IdNo INT PRIMARY KEY IDENTITY(1,1),
    FirstName NVARCHAR(50),
    LastName NVARCHAR(50),
    Department NVARCHAR(50),
    Salary DECIMAL(10,2),
    BankAccount NVARCHAR(30)
);

INSERT INTO Employee (FirstName, LastName, Department, Salary, BankAccount)
VALUES 
('Alice', 'Wanjiku', 'IT', 85000.00, '9810'),
('Brian', 'Otieno', 'HR', 65000.00, '5910'),
('Cynthia', 'Mwangi', 'Finance', 90000.00, '4756');

SELECT* FROM Employee;

Create a Simple Stored Procedure (Retrieve All Employees)
CREATE PROCEDURE GetAllEmployees
AS
BEGIN
    SELECT * FROM Employee;
END;
How to run it

EXEC GetAllEmployees;

-- Stored Procedure with Parameters (Filter by Department)

CREATE PROCEDURE GetEmployeesByDepartment
    @Department NVARCHAR(50)
AS
BEGIN
    SELECT * FROM Employee
    WHERE Department = @Department;
END;

EXEC GetEmployeesByDepartment @Department = 'IT';


    --  Update Data Using a Stored Procedure
     CREATE PROCEDURE UpdateEmployeeSalary
    @IdNo INT,
    @NewSalary DECIMAL(10,2)
AS
BEGIN
    UPDATE Employee
    SET Salary = @NewSalary
    WHERE IdNo = @IdNo;
END;

EXEC UpdateEmployeeSalary @IdNo = 1, @NewSalary = 9000;
SELECT* FROM Employee

-- Delete Data Using a Stored Procedure

CREATE PROCEDURE DeleteIdNo
    @IdNo INT
AS
BEGIN
    DELETE FROM Employee
    WHERE IdNo = @IdNo;
END;

EXEC DeleteIdNo @IdNo = 1;
SELECT * FROM Employee