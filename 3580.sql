WITH ranked AS (
    SELECT 
        employee_id, 
        rating, 
        ROW_NUMBER() OVER (PARTITION BY employee_id ORDER BY review_date DESC) AS rn_desc
    FROM performance_reviews
),
final AS (
    SELECT 
        employee_id,
        MAX(CASE WHEN rn_desc = 1 THEN rating END) AS latest_review,
        MAX(CASE WHEN rn_desc = 2 THEN rating END) AS middle_review,
        MAX(CASE WHEN rn_desc = 3 THEN rating END) AS oldest_review
    FROM ranked
    GROUP BY employee_id
)
SELECT 
    f.employee_id,
    e.name,
    (latest_review - oldest_review) AS improvement_score
FROM final f
JOIN employees e ON e.employee_id = f.employee_id
WHERE f.oldest_review < f.middle_review 
  AND f.middle_review < f.latest_review
ORDER BY improvement_score DESC, e.name;