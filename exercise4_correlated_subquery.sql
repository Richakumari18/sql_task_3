SELECT
    e.emp_no,
    e.first_name,
    e.last_name,
    s.salary,
    de.dept_no
FROM employees e
JOIN dept_emp de
    ON e.emp_no = de.emp_no
JOIN salaries s
    ON e.emp_no = s.emp_no
WHERE de.to_date > CURDATE()
  AND s.to_date > CURDATE()
  AND s.salary > (
      SELECT AVG(s2.salary)
      FROM employees e2
      JOIN dept_emp de2
          ON e2.emp_no = de2.emp_no
      JOIN salaries s2
          ON e2.emp_no = s2.emp_no
      WHERE de2.dept_no = de.dept_no
        AND de2.to_date > CURDATE()
        AND s2.to_date > CURDATE()
  )
LIMIT 10;
