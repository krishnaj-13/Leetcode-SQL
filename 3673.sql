WITH pur AS (
    SELECT DISTINCT session_id
    FROM app_events
    WHERE event_type = 'purchase'
),
scr AS (
    SELECT 
        session_id,
        TIMESTAMPDIFF(
            MINUTE,
            MIN(CASE WHEN event_type = 'app_open' THEN event_timestamp END),
            MAX(CASE WHEN event_type = 'app_close' THEN event_timestamp END)
        ) AS session_duration_minutes
    FROM app_events
    WHERE session_id NOT IN (SELECT * FROM pur)
    GROUP BY session_id
    HAVING SUM(CASE WHEN event_type = 'scroll' THEN 1 ELSE 0 END) > 4
       AND ROUND(SUM(CASE WHEN event_type = 'click' THEN 1 ELSE 0 END) / SUM(CASE WHEN event_type = 'scroll' THEN 1 ELSE 0 END), 2) < 0.2
       AND session_duration_minutes >= 30
)
SELECT 
    a.session_id,
    a.user_id,
    scr.session_duration_minutes,
    SUM(CASE WHEN event_type = 'scroll' THEN 1 ELSE 0 END) AS scroll_count
FROM app_events a
JOIN scr ON a.session_id = scr.session_id
GROUP BY a.session_id
ORDER BY scroll_count DESC, a.session_id;
