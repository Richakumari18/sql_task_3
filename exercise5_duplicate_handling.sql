SELECT
    first_name,
    last_name,
    birth_date,
    COUNT(*) AS duplicate_count
FROM employees
GROUP BY
    first_name,
    last_name,
    birth_date
HAVING COUNT(*) > 1
ORDER BY duplicate_count DESC;
