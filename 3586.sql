WITH neg AS (
    SELECT patient_id, test_date
    FROM covid_tests
    WHERE result = 'Negative'
),
fpos AS (
    SELECT patient_id, test_date
    FROM covid_tests
    WHERE result = 'Positive'
),
pos AS (
    SELECT patient_id, MIN(test_date) AS test_date
    FROM fpos
    GROUP BY patient_id
),
rec AS (
    SELECT 
        neg.patient_id,
        DATEDIFF(neg.test_date, pos.test_date) AS recovery_time
    FROM neg
    JOIN pos ON neg.patient_id = pos.patient_id
    WHERE neg.test_date > pos.test_date
    GROUP BY neg.patient_id
)
SELECT DISTINCT 
    p.patient_id,
    p.patient_name,
    p.age,
    rec.recovery_time
FROM patients p
JOIN rec ON p.patient_id = rec.patient_id
ORDER BY recovery_time, patient_name;
