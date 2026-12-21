SELECT
    d.dept_name,
    COUNT(CASE WHEN e.gender = 'M' THEN 1 END) AS male_employees,
    COUNT(CASE WHEN e.gender = 'F' THEN 1 END) AS female_employees,
    ROUND(
        100.0 * COUNT(CASE WHEN e.gender = 'F' THEN 1 END)
        / NULLIF(COUNT(*), 0), 2
    ) AS female_percentage
FROM departments d
JOIN dept_emp de
    ON d.dept_no = de.dept_no
JOIN employees e
    ON de.emp_no = e.emp_no
WHERE de.to_date > CURDATE()
GROUP BY d.dept_name
ORDER BY d.dept_name;
