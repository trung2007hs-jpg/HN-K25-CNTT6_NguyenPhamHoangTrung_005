DROP DATABASE hackathon;
CREATE DATABASE hackathon;
USE hackathon;

-- 1
CREATE TABLE Department(
	dept_id VARCHAR(5) PRIMARY KEY NOT NULL,
    dept_name VARCHAR(100) NOT NULL UNIQUE,
    location VARCHAR(100) NOT NULL,
    manager_name VARCHAR(50) NOT NULL
);

CREATE TABLE Employee(
	emp_id VARCHAR(5) PRIMARY KEY NOT NULL,
    emp_name VARCHAR(50) NOT NULL,
    dob DATE NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15) NOT NULL UNIQUE,
    dept_id VARCHAR(5) NOT NULL,
    FOREIGN KEY (dept_id) REFERENCES Department(dept_id)
);

CREATE TABLE Project(
	project_id VARCHAR(5) PRIMARY KEY NOT NULL,
    project_name VARCHAR(20) NOT NULL UNIQUE,
	start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    budget DECIMAL(10, 2) NOT NULL
);

CREATE TABLE Assignment(
	assignment_id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    emp_id VARCHAR(5) NOT NULL,
    project_id VARCHAR(5) NOT NULL,
    FOREIGN KEY (emp_id) REFERENCES Employee(emp_id),
    FOREIGN KEY (project_id) REFERENCES Project(project_id),
    role VARCHAR(20) NOT NULL,
    hours_worked INT NOT NULL
);

-- 2
INSERT INTO Department(dept_id, dept_name, location, manager_name) VALUES
('D01', 'IT', 'Floor 5', 'Nguyen Van An'),
('D02', 'HR', 'Floor 2', 'Tran Thi Binh'),
('D03', 'Sales', 'Floor 1', 'Le Van Cuong'),
('D04', 'Marketing', 'Floor 3', 'Pham Thi Duong'),
('D05', 'Finance', 'Floor 4', 'Hoang Van Tu');

INSERT INTO Employee(emp_id,emp_name, dob, email, phone, dept_id) VALUES
('E001', 'Nguyen Van Tuan', '1990-01-01', 'tuan@mail.com', '0901234567', 'D01'),
('E002', 'Tran Thi Lan', '1995-05-05', 'lan@mail.com', '0902345678', 'D02'),
('E003', 'Le Minh Khoi', '1992-10-10', 'khoi@mail.com', '0903456789', 'D01'),
('E004', 'Pham Hoang Nam', '1998-12-12', 'nam@mail.com', '0904567890', 'D03'),
('E005', 'Vu Minh Ha', '1996-07-07', 'ha@mail.com', '0905678901', 'D01');

INSERT INTO Project(project_id, project_name, start_date, end_date , budget) VALUES
('P001', 'Website Redesign', '2025-01-01', '2025-06-01', 50000.00),
('P002', 'Mobile App Dev', '2025-02-01', '2025-08-01', 80000.00),
('P003' , 'HR System', '2025-03-01', '2025-09-01', 30000.00),
('P004', 'Marketing Campaign', '2025-04-01', '2025-05-01', 10000.00),
('P005', 'AI Research', '2025-05-01', '2025-12-31', '100000.00');

INSERT INTO Assignment(emp_id, project_id, role, hours_worked) VALUES
('E001', 'P001', 'Developer', 150),
('E003', 'P001', 'Tester', 100),
('E001', 'P002', 'Tech Lead', 200),
('E005', 'P005', 'Data Scientist', 180),
('E004', 'P004', 'Content Creator', 50);

-- 3
UPDATE Department
SET location = 'Floor 10'
WHERE dept_id = 'D01';

-- 4
UPDATE Project
SET budget = budget * 1.1;

-- 5
DELETE FROM Assignment
WHERE hours_worked = 0
OR role = 'Intern';

-- 6
SELECT emp_id, emp_name, email 
FROM Employee
WHERE dept_id = 'D01';

-- 7
SELECT project_name, start_date, budget
FROM Project
WHERE project_name LIKE '%System%';

-- 8
SELECT project_id, project_name, budget
FROM Project
ORDER BY budget DESC;

-- 9
SELECT emp_id, emp_name, dob
FROM Employee
ORDER BY dob ASC
LIMIT 3;

-- 10
SELECT project_id, project_name
FROM Project
LIMIT 3 OFFSET 1;

-- 11
SELECT a.assignment_id, p.project_name, e.emp_name, a.role
FROM Assignment a 
INNER JOIN Project p
ON a.project_id = p.project_id
INNER JOIN Employee e
ON a.emp_id = e.emp_id 
WHERE hours_worked > 100;

-- 12
SELECT d.dept_id, d.dept_name, e.emp_name 
FROM Department d
LEFT JOIN Employee e
ON e.dept_id = d.dept_id;

-- 13
SELECT p.project_name, SUM(hours_worked) AS Total_Hours
FROM Assignment a
INNER JOIN Project p
ON p.project_id = a.project_id
GROUP BY a.project_id;

-- 14
SELECT d.dept_name, COUNT(e.dept_id) AS Employee_Count
FROM Department d
INNER JOIN Employee e
ON d.dept_id = e.dept_id
GROUP BY emp_id
HAVING COUNT(e.dept_id) >= 2







