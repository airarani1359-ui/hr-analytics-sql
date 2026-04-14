-- ============================================================
-- HR ANALYTICS PROJECT: Business Questions & SQL Queries
-- Author: [Your Name]
-- Tool: MySQL
-- ============================================================

USE hr_analytics;

-- ============================================================
-- SECTION A: WORKFORCE OVERVIEW
-- Basic queries — SELECT, WHERE, GROUP BY, ORDER BY
-- ============================================================

-- Q1. How many employees does each department have?
-- Business use: Understand headcount distribution across departments.

SELECT
    d.dept_name,
    COUNT(e.emp_id) AS total_employees
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
GROUP BY d.dept_name
ORDER BY total_employees DESC;

-- -------------------------------------------------------

-- Q2. What is the gender breakdown of the workforce?
-- Business use: Monitor gender diversity across the company.

SELECT
    gender,
    COUNT(*) AS total_employees,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM employees), 1) AS percentage
FROM employees
GROUP BY gender;

-- -------------------------------------------------------

-- Q3. How many employees are currently Active vs Resigned?
-- Business use: Track current headcount and total attrition.

SELECT
    employment_status,
    COUNT(*) AS count
FROM employees
GROUP BY employment_status;

-- -------------------------------------------------------

-- Q4. List all employees hired after January 2022, sorted by hire date.
-- Business use: Identify newer hires for onboarding follow-up.

SELECT
    emp_id,
    CONCAT(first_name, ' ', last_name) AS full_name,
    job_title,
    hire_date
FROM employees
WHERE hire_date >= '2022-01-01'
ORDER BY hire_date ASC;

-- -------------------------------------------------------

-- Q5. What is the average age of employees by department?
-- Business use: Detect aging workforce or young talent concentration.

SELECT
    d.dept_name,
    ROUND(AVG(e.age), 1) AS avg_age
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
GROUP BY d.dept_name
ORDER BY avg_age DESC;

-- ============================================================
-- SECTION B: ATTRITION ANALYSIS
-- Intermediate — CASE WHEN, date functions, JOINs
-- ============================================================

-- Q6. What is the attrition rate for each department?
-- Business use: Identify which departments are losing the most people.

SELECT
    d.dept_name,
    COUNT(e.emp_id) AS total_employees,
    SUM(CASE WHEN e.employment_status = 'Resigned' THEN 1 ELSE 0 END) AS resigned,
    ROUND(
        SUM(CASE WHEN e.employment_status = 'Resigned' THEN 1 ELSE 0 END) * 100.0
        / COUNT(e.emp_id), 1
    ) AS attrition_rate_pct
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
GROUP BY d.dept_name
ORDER BY attrition_rate_pct DESC;

-- -------------------------------------------------------

-- Q7. What is the average tenure (in years) of resigned employees by department?
-- Business use: Understand how long employees last before quitting.

SELECT
    d.dept_name,
    ROUND(AVG(DATEDIFF(e.resign_date, e.hire_date) / 365), 1) AS avg_tenure_years
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
WHERE e.employment_status = 'Resigned'
GROUP BY d.dept_name
ORDER BY avg_tenure_years ASC;

-- -------------------------------------------------------

-- Q8. List resigned employees who had a 'Poor' or 'Average' performance rating.
-- Business use: Determine if low performance correlates with resignations.

SELECT
    e.emp_id,
    CONCAT(e.first_name, ' ', e.last_name) AS full_name,
    d.dept_name,
    e.job_title,
    pr.rating,
    pr.score,
    e.resign_date
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
JOIN performance_reviews pr ON e.emp_id = pr.emp_id
WHERE e.employment_status = 'Resigned'
  AND pr.rating IN ('Poor', 'Average')
ORDER BY pr.score ASC;

-- -------------------------------------------------------

-- Q9. Which employees resigned within 2 years of joining? (Early attrition)
-- Business use: Flag onboarding or culture fit issues.

SELECT
    CONCAT(e.first_name, ' ', e.last_name) AS full_name,
    e.job_title,
    d.dept_name,
    e.hire_date,
    e.resign_date,
    ROUND(DATEDIFF(e.resign_date, e.hire_date) / 365, 1) AS tenure_years
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
WHERE e.employment_status = 'Resigned'
  AND DATEDIFF(e.resign_date, e.hire_date) < 730
ORDER BY tenure_years ASC;

-- ============================================================
-- SECTION C: SALARY & COMPENSATION ANALYSIS
-- Intermediate — Aggregations, JOINS, ranking
-- ============================================================

-- Q10. What is the average, minimum, and maximum salary per department?
-- Business use: Check pay equity and compensation benchmarks.

SELECT
    d.dept_name,
    ROUND(AVG(s.base_salary), 2) AS avg_salary,
    MIN(s.base_salary)           AS min_salary,
    MAX(s.base_salary)           AS max_salary
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
JOIN salaries s ON e.emp_id = s.emp_id
GROUP BY d.dept_name
ORDER BY avg_salary DESC;

-- -------------------------------------------------------

-- Q11. Who are the top 5 highest-paid active employees?
-- Business use: Retention risk — identify high earners to ensure satisfaction.

SELECT
    CONCAT(e.first_name, ' ', e.last_name) AS full_name,
    e.job_title,
    d.dept_name,
    s.base_salary,
    s.bonus,
    (s.base_salary + s.bonus) AS total_compensation
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
JOIN salaries s ON e.emp_id = s.emp_id
WHERE e.employment_status = 'Active'
ORDER BY total_compensation DESC
LIMIT 5;

-- -------------------------------------------------------

-- Q12. What is the total salary cost by department?
-- Business use: Budget planning and cost allocation per team.

SELECT
    d.dept_name,
    SUM(s.base_salary)           AS total_base_salary,
    SUM(s.bonus)                 AS total_bonus,
    SUM(s.base_salary + s.bonus) AS total_cost
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
JOIN salaries s ON e.emp_id = s.emp_id
WHERE e.employment_status = 'Active'
GROUP BY d.dept_name
ORDER BY total_cost DESC;

-- ============================================================
-- SECTION D: PERFORMANCE & ATTENDANCE ANALYSIS
-- Intermediate — Subqueries, CTE, CASE WHEN
-- ============================================================

-- Q13. Categorize all active employees by attendance rate into:
--      'Excellent' (>97%), 'Good' (90-97%), 'At Risk' (<90%)
-- Business use: Spot absenteeism early before it becomes a problem.

SELECT
    CONCAT(e.first_name, ' ', e.last_name) AS full_name,
    d.dept_name,
    a.days_present,
    a.total_working_days,
    ROUND(a.days_present * 100.0 / a.total_working_days, 1) AS attendance_pct,
    CASE
        WHEN a.days_present * 100.0 / a.total_working_days >= 97 THEN 'Excellent'
        WHEN a.days_present * 100.0 / a.total_working_days >= 90 THEN 'Good'
        ELSE 'At Risk'
    END AS attendance_category
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
JOIN attendance a ON e.emp_id = a.emp_id
WHERE e.employment_status = 'Active'
ORDER BY attendance_pct ASC;

-- -------------------------------------------------------

-- Q14. Find employees whose performance score is above the company average.
-- Business use: Identify high performers for promotion or rewards.

SELECT
    CONCAT(e.first_name, ' ', e.last_name) AS full_name,
    d.dept_name,
    e.job_title,
    pr.score,
    pr.rating
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
JOIN performance_reviews pr ON e.emp_id = pr.emp_id
WHERE pr.score > (SELECT AVG(score) FROM performance_reviews)
  AND e.employment_status = 'Active'
ORDER BY pr.score DESC;

-- -------------------------------------------------------

-- Q15. Combined Risk Report: Flag active employees with BOTH
--      low performance (score < 65) AND poor attendance (< 90%)
-- Business use: These employees are highest flight risk — HR should intervene.

WITH risk_employees AS (
    SELECT
        e.emp_id,
        CONCAT(e.first_name, ' ', e.last_name) AS full_name,
        d.dept_name,
        e.job_title,
        pr.score AS performance_score,
        pr.rating,
        ROUND(a.days_present * 100.0 / a.total_working_days, 1) AS attendance_pct
    FROM employees e
    JOIN departments d    ON e.dept_id = d.dept_id
    JOIN performance_reviews pr ON e.emp_id = pr.emp_id
    JOIN attendance a     ON e.emp_id = a.emp_id
    WHERE e.employment_status = 'Active'
)
SELECT *
FROM risk_employees
WHERE performance_score < 65
  AND attendance_pct < 90
ORDER BY performance_score ASC;
