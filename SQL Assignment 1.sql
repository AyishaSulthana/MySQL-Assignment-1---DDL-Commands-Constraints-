CREATE DATABASE Employees;
USE Employees;
CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50) NOT NULL UNIQUE
);
CREATE TABLE Location (
    location_id INT AUTO_INCREMENT PRIMARY KEY,
    location_name VARCHAR(100) NOT NULL UNIQUE
);
CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    gender CHAR(1) CHECK (gender IN ('M', 'F')),
    age INT CHECK (age >= 18),
    designation VARCHAR(100),
    hire_date DATE DEFAULT (CURRENT_DATE),
    department_id INT,
    location_id INT,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id),
    FOREIGN KEY (location_id) REFERENCES Location(location_id)
);
ALTER TABLE Employees ADD email VARCHAR(100);
ALTER TABLE Employees MODIFY designation VARCHAR(150);
ALTER TABLE Employees DROP COLUMN age;
ALTER TABLE Employees RENAME COLUMN hire_date TO date_of_joining;
RENAME TABLE Departments TO Departments_Info;
RENAME TABLE Location TO Locations;
TRUNCATE TABLE Employees;
DROP TABLE Employees;
DROP DATABASE employee;
DROP DATABASE IF EXISTS employee;
CREATE DATABASE employee;
USE employee;

CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE Location (
    location_id INT AUTO_INCREMENT PRIMARY KEY,
    location_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    gender CHAR(1) CHECK (gender IN ('M', 'F')),
    age INT CHECK (age >= 18),
    designation VARCHAR(100),
    hire_date DATE DEFAULT (CURRENT_DATE),
    department_id INT,
    location_id INT,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id),
    FOREIGN KEY (location_id) REFERENCES Location(location_id)
);

USE employee;
INSERT INTO Departments (department_id, department_name)
VALUES 
(101, 'HR'),
(102, 'Finance'),
(103, 'IT'),
(104, 'Sales');
SELECT * FROM Departments;
INSERT INTO Location (location_name)
VALUES 
('Hyderabad'),
('Chennai'),
('Bangalore');

INSERT INTO Employees 
(employee_id, employee_name, gender, age, designation, department_id, location_id)
VALUES
(1, 'Ayesha Khan', 'F', 25, 'HR Executive', 101, 1),
(2, 'Ravi Kumar', 'M', 28, 'Accountant', 102,2),
(3, 'Fatima Bano', 'F', 30, 'Software Engineer', 103, 3),
(4, 'Ramesh Rao', 'M', 35, 'Sales Manager', 104, 1);

SELECT * FROM Employees;
SELECT e.employee_name, e.designation, d.department_name, l.location_name
FROM Employees e
JOIN Departments d ON e.department_id = d.department_id
JOIN Location l ON e.location_id = l.location_id;











