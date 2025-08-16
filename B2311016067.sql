CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50),
    location VARCHAR(50)
);

INSERT INTO departments (dept_id, dept_name, location) VALUES
(1, 'HR', 'New York'),
(2, 'Finance', 'Chicago'),
(3, 'IT', 'San Francisco'),
(4, 'Marketing', 'Boston'),
(5, 'Sales', 'Los Angeles'),
(6, 'Operations', 'Houston'),
(7, 'Legal', 'Washington'),
(8, 'R&D', 'Seattle'),
(9, 'Support', 'Denver'),
(10, 'Admin', 'Miami');

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    salary DECIMAL(10,2),
    dept_id INT NULL,
    hire_date DATE,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

INSERT INTO employees (emp_id, emp_name, salary, dept_id, hire_date) VALUES
(101, 'Alice Johnson', 60000, 1, '2020-01-15'),
(102, 'Bob Smith', 75000, 2, '2019-03-10'),
(103, 'Charlie Lee', 85000, 3, '2018-07-23'),
(104, 'Diana Prince', 65000, 4, '2021-05-05'),
(105, 'Ethan Hunt', 72000, 5, '2020-09-18'),
(106, 'Fiona Davis', 55000, NULL, '2022-01-12'),
(107, 'George Miller', 90000, 3, '2017-06-30'),
(108, 'Hannah Wilson', 58000, 6, '2021-11-20'),
(109, 'Ian Wright', 67000, 7, '2020-04-01'),
(110, 'Jane Carter', 50000, NULL, '2022-08-15'); 

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(50),
    budget DECIMAL(12,2),
    start_date DATE,
    end_date DATE
);

INSERT INTO projects (project_id, project_name, budget, start_date, end_date) VALUES
(201, 'Project Apollo', 1000000, '2021-01-01', '2022-12-31'),
(202, 'Project Orion', 500000, '2020-06-15', '2021-06-14'),
(203, 'Project Titan', 750000, '2022-03-01', '2023-02-28'),
(204, 'Project Neptune', 200000, '2021-09-01', '2022-08-31'),
(205, 'Project Mercury', 300000, '2020-05-20', '2021-05-19'),
(206, 'Project Venus', 600000, '2022-07-01', '2023-06-30'),
(207, 'Project Mars', 400000, '2021-10-01', '2022-09-30'),
(208, 'Project Jupiter', 900000, '2019-01-01', '2021-12-31'),
(209, 'Project Saturn', 800000, '2020-08-10', '2022-08-09'),
(210, 'Project Pluto', 150000, '2023-01-01', '2023-12-31');

CREATE TABLE employee_projects (
    emp_id INT,
    project_id INT,
    hours_worked INT,
    PRIMARY KEY (emp_id, project_id),
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id),
    FOREIGN KEY (project_id) REFERENCES projects(project_id)
);

INSERT INTO employee_projects (emp_id, project_id, hours_worked) VALUES
(101, 201, 120),
(102, 202, 90),
(103, 201, 150),
(103, 203, 100),
(104, 204, 80),
(105, 205, 110),
(107, 206, 200),
(108, 207, 75),
(109, 209, 95),
(101, 210, 50);

-- ●  Write a query to display all employees along with their department names (include 
-- employees without departments). 
SELECT e.emp_id, e.emp_name, d.dept_name
FROM employees e
LEFT JOIN departments d 
    ON e.dept_id = d.dept_id;

-- ●  Write a query to show all departments and their employees (include departments 
-- without employees). 
SELECT d.dept_id, d.dept_name, e.emp_id, e.emp_name
FROM departments d
LEFT JOIN employees e
    ON d.dept_id = e.dept_id;

-- ●  Write a query to find employees who are not assigned to any department. 
SELECT e.emp_id, e.emp_name
FROM employees e
LEFT JOIN departments d 
    ON e.dept_id = d.dept_id
WHERE d.dept_id IS NULL;

-- Part 2: Complex Joins 
-- ●  Write a query to display all projects with the names of employees working on them 
-- (include projects with no employees assigned).
SELECT p.project_id, p.project_name, e.emp_id, e.emp_name
FROM projects p
LEFT JOIN employee_projects ep 
    ON p.project_id = ep.project_id
LEFT JOIN employees e 
    ON ep.emp_id = e.emp_id;

-- ●  Write a query to calculate the total hours worked per department (include 
-- departments with no hours worked). 
SELECT d.dept_id, d.dept_name, 
       COALESCE(SUM(ep.hours_worked), 0) AS total_hours
FROM departments d
LEFT JOIN employees e 
    ON d.dept_id = e.dept_id
LEFT JOIN employee_projects ep 
    ON e.emp_id = ep.emp_id
GROUP BY d.dept_id, d.dept_name;

-- ●  Write a query to find employees who aren't working on any projects.
SELECT e.emp_id, e.emp_name
FROM employees e
LEFT JOIN employee_projects ep 
    ON e.emp_id = ep.emp_id
WHERE ep.project_id IS NULL;
