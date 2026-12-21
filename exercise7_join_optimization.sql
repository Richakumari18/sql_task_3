SELECT
    d.dept_name,
    COUNT(DISTINCT e.emp_no) AS employee_count,
    ROUND(AVG(s.salary), 2) AS average_salary
FROM departments d
INNER JOIN dept_emp de
    ON d.dept_no = de.dept_no
INNER JOIN employees e
    ON de.emp_no = e.emp_no
INNER JOIN salaries s
    ON e.emp_no = s.emp_no
WHERE de.to_date > CURDATE()
  AND s.to_date > CURDATE()
GROUP BY d.dept_name
ORDER BY employee_count DESC;
