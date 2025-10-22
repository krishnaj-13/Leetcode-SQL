WITH final AS (
    SELECT
        s3.id,
        s3.visit_date,
        s3.people
    FROM Stadium s1
    JOIN Stadium s2 ON s1.id = s2.id + 1
    JOIN Stadium s3 ON s2.id = s3.id + 1
    WHERE s1.people >= 100
      AND s2.people >= 100
      AND s3.people >= 100

    UNION ALL

    SELECT
        s2.id,
        s2.visit_date,
        s2.people
    FROM Stadium s1
    JOIN Stadium s2 ON s1.id = s2.id + 1
    JOIN Stadium s3 ON s2.id = s3.id + 1
    WHERE s1.people >= 100
      AND s2.people >= 100
      AND s3.people >= 100

    UNION ALL

    SELECT
        s1.id,
        s1.visit_date,
        s1.people
    FROM Stadium s1
    JOIN Stadium s2 ON s1.id = s2.id + 1
    JOIN Stadium s3 ON s2.id = s3.id + 1
    WHERE s1.people >= 100
      AND s2.people >= 100
      AND s3.people >= 100
)
SELECT DISTINCT
    id,
    visit_date,
    people
FROM final
ORDER BY visit_date;
