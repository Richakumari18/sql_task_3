

-- 1. Error: Ambiguous column name
-- Solution: Use table aliases.
SELECT e.emp_no, e.first_name
FROM employees e;

-- 2. Error: Duplicate rows after JOIN
-- Solution: Use DISTINCT when appropriate.
SELECT DISTINCT e.emp_no
FROM employees e
JOIN dept_emp de
ON e.emp_no = de.emp_no;

-- 3. Error: Missing matching records
-- Solution: Use LEFT JOIN.
SELECT e.emp_no, e.first_name, de.dept_no
FROM employees e
LEFT JOIN dept_emp de
ON e.emp_no = de.emp_no;

-- 4. Error: Incorrect JOIN condition
-- Solution: Join using matching primary and foreign keys.
SELECT e.emp_no, d.dept_name
FROM employees e
JOIN dept_emp de ON e.emp_no = de.emp_no
JOIN departments d ON de.dept_no = d.dept_no;
