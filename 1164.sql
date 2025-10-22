SELECT
    p.product_id,
    IFNULL(new_price, 10) AS price
FROM (
    SELECT DISTINCT product_id
    FROM Products
) p
LEFT JOIN Products pro
    ON pro.product_id = p.product_id
   AND pro.change_date = (
        SELECT MAX(change_date)
        FROM Products pr
        WHERE p.product_id = pr.product_id
          AND change_date <= '2019-08-16'
    );
