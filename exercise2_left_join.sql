SELECT
    e.emp_no,
    CONCAT(e.first_name, ' ', e.last_name) AS employee_name,
    CONCAT(m.first_name, ' ', m.last_name) AS manager_name,
    dm.dept_no
FROM employees e
LEFT JOIN dept_emp de
    ON e.emp_no = de.emp_no
    AND de.to_date > CURDATE()
LEFT JOIN dept_manager dm
    ON de.dept_no = dm.dept_no
    AND dm.to_date > CURDATE()
LEFT JOIN employees m
    ON dm.emp_no = m.emp_no
LIMIT 10;
