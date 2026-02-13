show databases; // to showing all entier databases in my sql workbench present data
create database Employee; // to data employee table 
show databases; // to showing all the databases in our databases;
use Employee; // to using what we need data want
CREATE TABLE departments (
    dept_id INT PRIMARY KEY AUTO_INCREMENT,
    dept_name VARCHAR(50)
); // to create employee table 
show tables; // to showing values in we creating one 
select*from departments;
CREATE TABLE employees (
    emp_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50),
    salary INT,
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
); // to create employees table
show tables; //to showing values
select*from employees;
INSERT INTO departments (dept_name) VALUES
('HR'),
('Development'),
('Testing'),
('Support'); // passing values to departments table
select *from departments;
INSERT INTO employees (name, salary, dept_id) VALUES
('Ravi Kumar', 30000, 1),
('Sita Reddy', 45000, 2),
('Anil Sharma', 50000, 2),
('Priya Singh', 38000, 3),
('Kiran Rao', 32000, 4); // to passing values from employees tables
SELECT * FROM employees; 
ALTER TABLE employees
ADD designation VARCHAR(50); // add desgination columns;
UPDATE employees
SET designation = 'Software Engineer'
WHERE emp_id = 2;
ALTER TABLE employees
ADD date_of_joining DATE; // add date of joining 
UPDATE employees
SET date_of_joining = '2024-06-15'
WHERE emp_id = 1; 
SELECT name, salary
FROM employees
WHERE salary > 40000; // salary filter query;
SELECT d.dept_name, AVG(e.salary) AS avg_salary
FROM employees e
JOIN departments d
ON e.dept_id = d.dept_id
GROUP BY d.dept_name; // department wise average salary
