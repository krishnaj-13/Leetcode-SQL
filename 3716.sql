WITH cancel AS (
    SELECT DISTINCT user_id
    FROM subscription_events s
    WHERE event_type != 'cancel'
      AND event_date = (
          SELECT MAX(event_date)
          FROM subscription_events
          WHERE s.user_id = user_id
          GROUP BY user_id
      )
),
downgrade AS (
    SELECT user_id
    FROM subscription_events
    WHERE event_type = 'downgrade'
      AND user_id IN (SELECT * FROM cancel)
    GROUP BY user_id
)
SELECT 
    s.user_id,
    s.plan_name AS current_plan,
    s.monthly_amount AS current_monthly_amount,
    (
        SELECT MAX(monthly_amount)
        FROM subscription_events
        WHERE s.user_id = user_id
        GROUP BY user_id
    ) AS max_historical_amount,
    DATEDIFF(s.event_date, e.event_date) AS days_as_subscriber
FROM subscription_events s
JOIN subscription_events e 
  ON s.user_id = e.user_id
 AND DATEDIFF(s.event_date, e.event_date) >= 60
WHERE s.plan_name = 'basic'
  AND s.event_date = (
      SELECT MAX(event_date)
      FROM subscription_events
      WHERE s.user_id = user_id
      GROUP BY user_id
  )
  AND s.user_id IN (SELECT * FROM downgrade)
GROUP BY s.user_id
ORDER BY days_as_subscriber DESC, s.user_id;