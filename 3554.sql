WITH tab AS (
    SELECT 
        pp.user_id,
        pp.product_id,
        pi.category
    FROM ProductPurchases pp
    JOIN ProductInfo pi ON pp.product_id = pi.product_id
)
SELECT
    t1.category AS category1,
    t2.category AS category2,
    COUNT(DISTINCT t1.user_id) AS customer_count
FROM tab t1
JOIN tab t2 ON t1.user_id = t2.user_id AND t1.category < t2.category
GROUP BY t1.category, t2.category
HAVING customer_count > 2
ORDER BY customer_count DESC, category1, category2;
