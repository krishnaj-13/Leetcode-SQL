WITH harry AS (
    SELECT customer_id
    FROM customer_transactions
    GROUP BY customer_id
    HAVING SUM(CASE WHEN transaction_type = 'purchase' THEN 1 ELSE 0 END) > 2
),
tattu AS (
    SELECT customer_id
    FROM customer_transactions
    WHERE customer_id IN (SELECT * FROM harry)
    GROUP BY customer_id
    HAVING SUM(CASE WHEN transaction_type = 'refund' THEN 1 ELSE 0 END) / COUNT(*) < 0.2
)
SELECT customer_id
FROM customer_transactions
WHERE customer_id IN (SELECT * FROM tattu)
GROUP BY customer_id
HAVING DATEDIFF(MAX(transaction_date), MIN(transaction_date)) > 29;
