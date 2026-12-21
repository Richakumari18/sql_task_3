(SELECT
    emp_no,
    first_name,
    last_name,
    'Male' AS gender
 FROM employees
 WHERE gender = 'M'
 LIMIT 5)

UNION

(SELECT
    emp_no,
    first_name,
    last_name,
    'Female' AS gender
 FROM employees
 WHERE gender = 'F'
 LIMIT 5);
