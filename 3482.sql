WITH RECURSIVE Hierarchy AS (
    SELECT 
        employee_id,
        employee_name,
        manager_id,
        salary,
        1 AS level
    FROM Employees
    WHERE manager_id IS NULL

    UNION ALL

    SELECT 
        e.employee_id,
        e.employee_name,
        e.manager_id,
        e.salary,
        h.level + 1
    FROM Employees e
    JOIN Hierarchy h ON e.manager_id = h.employee_id
),
Subordinates AS (
    SELECT 
        manager_id AS manager,
        employee_id,
        salary
    FROM Employees
    WHERE manager_id IS NOT NULL

    UNION ALL

    SELECT 
        s.manager,
        e.employee_id,
        e.salary
    FROM Employees e
    JOIN Subordinates s ON e.manager_id = s.employee_id
),
Aggregates AS (
    SELECT 
        e.employee_id,
        COUNT(s.employee_id) AS team_size,
        COALESCE(SUM(s.salary), 0) + e.salary AS budget
    FROM Employees e
    LEFT JOIN Subordinates s ON e.employee_id = s.manager
    GROUP BY e.employee_id, e.salary
)
SELECT 
    h.employee_id,
    h.employee_name,
    h.level,
    a.team_size,
    a.budget
FROM Hierarchy h
JOIN Aggregates a ON h.employee_id = a.employee_id
ORDER BY h.level ASC, a.budget DESC, h.employee_name ASC;