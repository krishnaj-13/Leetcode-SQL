SELECT
    name
FROM SalesPerson
WHERE name NOT IN (
    SELECT s.name
    FROM SalesPerson s
    LEFT JOIN Orders o ON s.sales_id = o.sales_id
    WHERE o.com_id IN (
        SELECT com_id
        FROM Company
        WHERE name = 'RED'
    )
);
