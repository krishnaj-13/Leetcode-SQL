SELECT 
    student_id,
    subject,
    MAX(CASE 
            WHEN (student_id, exam_date) IN (
                SELECT student_id, MIN(exam_date)
                FROM Scores
                GROUP BY student_id, subject
            ) THEN score
            ELSE 0
        END) AS first_score,
    MAX(CASE 
            WHEN (student_id, exam_date) IN (
                SELECT student_id, MAX(exam_date)
                FROM Scores
                GROUP BY student_id, subject
            ) THEN score
            ELSE 0
        END) AS latest_score
FROM Scores
GROUP BY student_id, subject
HAVING COUNT(student_id) > 1
   AND first_score < latest_score
ORDER BY student_id, subject;
