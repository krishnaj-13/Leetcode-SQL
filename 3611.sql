SELECT 
    e.*,
    m.meeting_heavy_weeks
FROM employees e
JOIN (
    SELECT 
        employee_id,
        COUNT(*) AS meeting_heavy_weeks
    FROM (
        SELECT employee_id
        FROM meetings
        GROUP BY employee_id, YEARWEEK(meeting_date, 1)
        HAVING SUM(duration_hours) > 20
    ) a
    GROUP BY employee_id
    HAVING COUNT(*) > 1
) m ON e.employee_id = m.employee_id
ORDER BY m.meeting_heavy_weeks DESC, e.employee_name;
