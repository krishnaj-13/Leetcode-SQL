SELECT
    e.employee_id,
    e.name,
    COUNT(*) AS reports_count,
    ROUND(AVG(e1.age)) AS average_age
FROM Employees e
INNER JOIN Employees e1 ON e.employee_id = e1.reports_to
GROUP BY e1.reports_to
ORDER BY e.employee_id;