-- 1.Table Creation(CREATE)
CREATE DATABASE employee;
USE employee;
CREATE TABLE Departments(department_id INT,department_name VARCHAR(100));
CREATE TABLE Location(location_id INT,location VARCHAR(30));
CREATE TABLE Employees(employee_id INT,employee_name VARCHAR(50),gender ENUM('M','F'),age INT,hire_date DATE,designation VARCHAR(100),department_id INT,location_id INT,salary DECIMAL(10,2));
-- 2.TABLE ALTERATION(ALTER)
ALTER TABLE Employees ADD COLUMN email VARCHAR(100);
ALTER TABLE Employees MODIFY COLUMN designation VARCHAR(255);
ALTER TABLE Employees DROP COLUMN age;
ALTER TABLE Employees RENAME COLUMN hire_date TO date_of_joining;
-- 3.Table Renaming(RENAME)
RENAME TABLE Departments TO Departments_Info;
RENAME TABLE Location TO Locations;
-- 4.TABLE TRUNCATION(TRUNCATE)
TRUNCATE TABLE Employees;
-- 5.DATABASE and TABLE Dropping(DROP)
DROP TABLE Employees;
DROP DATABASE employee;
-- CONSTRAINTS
DROP DATABASE IF EXISTS employee;
CREATE DATABASE employee;
USE employee;
CREATE TABLE Departments (department_id   INT PRIMARY KEY,department_name VARCHAR(100) NOT NULL UNIQUE);
CREATE TABLE Location (location_id INT AUTO_INCREMENT PRIMARY KEY,location VARCHAR(30) NOT NULL UNIQUE);
CREATE TABLE Employees(employee_id INT PRIMARY KEY,employee_name VARCHAR(50) NOT NULL,gender ENUM('M','F') NOT NULL,age INT NOT NULL CHECK (age >= 18),hire_date DATE DEFAULT (CURRENT_DATE),
designation VARCHAR(100),department_id INT,location_id INT,salary DECIMAL(10,2),FOREIGN KEY (department_id) REFERENCES Departments(department_id),
FOREIGN KEY (location_id)REFERENCES Location(location_id));
Describe Departments;
Describe Location;
Describe Employees;