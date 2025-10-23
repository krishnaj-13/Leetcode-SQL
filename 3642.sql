WITH rohit AS (
    SELECT 
        book_id,
        SUM(CASE WHEN session_rating < 3 THEN 1 ELSE 0 END) AS low,
        SUM(CASE WHEN session_rating > 3 THEN 1 ELSE 0 END) AS high,
        (MAX(session_rating) - MIN(session_rating)) AS rating_spread,
        COUNT(*) AS total
    FROM reading_sessions
    GROUP BY book_id
    HAVING total > 4 AND low != 0 AND high != 0
)
SELECT 
    b.*,
    r.rating_spread,
    ROUND((r.low + r.high) / r.total, 2) AS polarization_score
FROM books b
JOIN rohit r ON b.book_id = r.book_id
HAVING polarization_score >= 0.6
ORDER BY polarization_score DESC, b.title DESC;
