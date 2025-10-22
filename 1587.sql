SELECT
    u.name,
    IF(SUM(a.amount) IS NOT NULL, SUM(a.amount), 0) AS balance
FROM Users u
LEFT JOIN Transactions a ON u.account = a.account
GROUP BY u.account
HAVING SUM(a.amount) > 10000;