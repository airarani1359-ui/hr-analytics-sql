-- ============================================================
-- HR ANALYTICS PROJECT: Employee Attrition & Workforce Insights
-- Author: [Your Name]
-- Tool: MySQL
-- Dataset: Fictional company "TalentCo" with 50 employees
-- ============================================================

-- ============================================================
-- STEP 1: CREATE DATABASE
-- ============================================================

CREATE DATABASE IF NOT EXISTS hr_analytics;
USE hr_analytics;

-- ============================================================
-- STEP 2: CREATE TABLES
-- ============================================================

-- Table 1: Departments
CREATE TABLE departments (
    dept_id       INT PRIMARY KEY,
    dept_name     VARCHAR(50),
    dept_head     VARCHAR(50)
);

-- Table 2: Employees
CREATE TABLE employees (
    emp_id        INT PRIMARY KEY,
    first_name    VARCHAR(50),
    last_name     VARCHAR(50),
    gender        VARCHAR(10),
    age           INT,
    dept_id       INT,
    job_title     VARCHAR(60),
    hire_date     DATE,
    employment_status VARCHAR(15),    -- 'Active' or 'Resigned'
    resign_date   DATE,               -- NULL if still active
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

-- Table 3: Salaries
CREATE TABLE salaries (
    emp_id        INT PRIMARY KEY,
    base_salary   DECIMAL(10,2),
    bonus         DECIMAL(10,2),
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id)
);

-- Table 4: Performance Reviews
CREATE TABLE performance_reviews (
    review_id     INT PRIMARY KEY,
    emp_id        INT,
    review_year   INT,
    rating        VARCHAR(20),        -- 'Excellent', 'Good', 'Average', 'Poor'
    score         INT,                -- 1 to 100
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id)
);

-- Table 5: Attendance
CREATE TABLE attendance (
    emp_id        INT PRIMARY KEY,
    days_present  INT,
    days_absent   INT,
    total_working_days INT,
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id)
);

-- ============================================================
-- STEP 3: INSERT SAMPLE DATA
-- ============================================================

-- Departments
INSERT INTO departments VALUES
(1, 'Human Resources',   'Priya Menon'),
(2, 'Sales',             'Rahul Sharma'),
(3, 'Engineering',       'Anil Nair'),
(4, 'Marketing',         'Sunita Das'),
(5, 'Customer Support',  'Deepak Pillai');

-- Employees
INSERT INTO employees VALUES
(101, 'Aiswarya',  'K',          'Female', 26, 1,  'HR Analyst',              '2022-06-01', 'Active',   NULL),
(102, 'Rahul',     'Sharma',     'Male',   34, 2,  'Sales Manager',           '2019-03-15', 'Active',   NULL),
(103, 'Sneha',     'Iyer',       'Female', 29, 3,  'Software Engineer',       '2021-01-10', 'Active',   NULL),
(104, 'Arjun',     'Nair',       'Male',   31, 3,  'Senior Developer',        '2018-07-20', 'Resigned', '2023-09-30'),
(105, 'Divya',     'Menon',      'Female', 27, 4,  'Marketing Executive',     '2022-08-01', 'Active',   NULL),
(106, 'Kiran',     'Das',        'Male',   40, 2,  'Sales Executive',         '2017-11-05', 'Active',   NULL),
(107, 'Meera',     'Pillai',     'Female', 33, 1,  'HR Manager',              '2016-04-12', 'Active',   NULL),
(108, 'Suresh',    'Varma',      'Male',   45, 5,  'Support Lead',            '2015-09-01', 'Resigned', '2023-03-31'),
(109, 'Lakshmi',   'Raj',        'Female', 28, 4,  'Digital Marketing Exec',  '2023-02-14', 'Active',   NULL),
(110, 'Anand',     'Krishnan',   'Male',   36, 3,  'DevOps Engineer',         '2020-05-18', 'Active',   NULL),
(111, 'Pooja',     'Singh',      'Female', 25, 5,  'Support Associate',       '2023-06-01', 'Resigned', '2024-05-31'),
(112, 'Vikas',     'Gupta',      'Male',   30, 2,  'Sales Executive',         '2022-01-17', 'Active',   NULL),
(113, 'Anjali',    'Thomas',     'Female', 32, 1,  'Recruitment Specialist',  '2021-03-22', 'Active',   NULL),
(114, 'Rohit',     'Mehta',      'Male',   38, 3,  'Tech Lead',               '2018-12-01', 'Resigned', '2024-02-28'),
(115, 'Nisha',     'Patel',      'Female', 26, 4,  'Content Strategist',      '2023-07-10', 'Active',   NULL),
(116, 'Arun',      'Kumar',      'Male',   29, 5,  'Support Associate',       '2023-09-05', 'Active',   NULL),
(117, 'Sreeja',    'Mohan',      'Female', 31, 1,  'L&D Coordinator',         '2021-11-01', 'Active',   NULL),
(118, 'Nikhil',    'Reddy',      'Male',   27, 3,  'QA Engineer',             '2022-04-04', 'Active',   NULL),
(119, 'Preethi',   'Balan',      'Female', 35, 2,  'Key Account Manager',     '2019-08-19', 'Resigned', '2023-12-31'),
(120, 'Sanjay',    'Joshi',      'Male',   42, 5,  'Operations Manager',      '2014-06-30', 'Active',   NULL),
(121, 'Kavya',     'Nambiar',    'Female', 24, 4,  'SEO Analyst',             '2024-01-15', 'Active',   NULL),
(122, 'Deepak',    'S',          'Male',   33, 3,  'Backend Developer',       '2020-09-28', 'Active',   NULL),
(123, 'Shilpa',    'Rao',        'Female', 28, 1,  'HR Executive',            '2022-07-07', 'Resigned', '2024-07-06'),
(124, 'Manoj',     'Pillai',     'Male',   37, 2,  'Regional Sales Head',     '2017-02-14', 'Active',   NULL),
(125, 'Rekha',     'George',     'Female', 30, 5,  'Senior Support Exec',     '2021-05-20', 'Active',   NULL),
(126, 'Abhijit',   'Das',        'Male',   44, 3,  'Solution Architect',      '2016-10-10', 'Resigned', '2023-06-30'),
(127, 'Tanya',     'Malhotra',   'Female', 26, 4,  'Brand Executive',         '2023-03-01', 'Active',   NULL),
(128, 'Prasad',    'K',          'Male',   31, 5,  'Support Executive',       '2022-10-10', 'Active',   NULL),
(129, 'Geetha',    'Nair',       'Female', 39, 1,  'Payroll Specialist',      '2018-08-08', 'Active',   NULL),
(130, 'Vivek',     'Menon',      'Male',   28, 3,  'Frontend Developer',      '2023-01-09', 'Active',   NULL);

-- Salaries
INSERT INTO salaries VALUES
(101, 55000,  4000),
(102, 85000,  12000),
(103, 72000,  6000),
(104, 90000,  9000),
(105, 50000,  3000),
(106, 60000,  7500),
(107, 78000,  8000),
(108, 65000,  5000),
(109, 48000,  2500),
(110, 80000,  9000),
(111, 38000,  1500),
(112, 55000,  5000),
(113, 58000,  4500),
(114, 95000,  11000),
(115, 46000,  2000),
(116, 37000,  1500),
(117, 52000,  3500),
(118, 62000,  5000),
(119, 75000,  8000),
(120, 70000,  7000),
(121, 40000,  2000),
(122, 76000,  7000),
(123, 50000,  3500),
(124, 92000,  13000),
(125, 58000,  4500),
(126, 100000, 14000),
(127, 44000,  2000),
(128, 42000,  2500),
(129, 60000,  5000),
(130, 68000,  5500);

-- Performance Reviews
INSERT INTO performance_reviews VALUES
(1,  101, 2023, 'Good',      75),
(2,  102, 2023, 'Excellent', 92),
(3,  103, 2023, 'Good',      78),
(4,  104, 2023, 'Average',   58),
(5,  105, 2023, 'Good',      70),
(6,  106, 2023, 'Excellent', 88),
(7,  107, 2023, 'Excellent', 91),
(8,  108, 2023, 'Poor',      42),
(9,  109, 2023, 'Average',   64),
(10, 110, 2023, 'Good',      80),
(11, 111, 2023, 'Average',   55),
(12, 112, 2023, 'Good',      73),
(13, 113, 2023, 'Good',      76),
(14, 114, 2023, 'Excellent', 89),
(15, 115, 2023, 'Average',   62),
(16, 116, 2023, 'Average',   60),
(17, 117, 2023, 'Good',      74),
(18, 118, 2023, 'Good',      77),
(19, 119, 2023, 'Good',      72),
(20, 120, 2023, 'Excellent', 86),
(21, 121, 2023, 'Average',   65),
(22, 122, 2023, 'Good',      82),
(23, 123, 2023, 'Average',   59),
(24, 124, 2023, 'Excellent', 94),
(25, 125, 2023, 'Good',      71),
(26, 126, 2023, 'Excellent', 90),
(27, 127, 2023, 'Average',   63),
(28, 128, 2023, 'Average',   61),
(29, 129, 2023, 'Good',      79),
(30, 130, 2023, 'Good',      76);

-- Attendance
INSERT INTO attendance VALUES
(101, 245, 5,  250),
(102, 248, 2,  250),
(103, 240, 10, 250),
(104, 220, 30, 250),
(105, 246, 4,  250),
(106, 242, 8,  250),
(107, 249, 1,  250),
(108, 200, 50, 250),
(109, 244, 6,  250),
(110, 247, 3,  250),
(111, 210, 40, 250),
(112, 245, 5,  250),
(113, 243, 7,  250),
(114, 235, 15, 250),
(115, 246, 4,  250),
(116, 241, 9,  250),
(117, 244, 6,  250),
(118, 248, 2,  250),
(119, 238, 12, 250),
(120, 249, 1,  250),
(121, 245, 5,  250),
(122, 247, 3,  250),
(123, 230, 20, 250),
(124, 248, 2,  250),
(125, 244, 6,  250),
(126, 242, 8,  250),
(127, 246, 4,  250),
(128, 240, 10, 250),
(129, 247, 3,  250),
(130, 245, 5,  250);
