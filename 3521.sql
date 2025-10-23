WITH tab AS (
    SELECT 
        pp.user_id,
        pp.product_id,
        pi.category
    FROM ProductPurchases pp
    JOIN ProductInfo pi ON pp.product_id = pi.product_id
)
SELECT
    t1.product_id AS product1_id,
    t2.product_id AS product2_id,
    t1.category AS product1_category,
    t2.category AS product2_category,
    COUNT(DISTINCT t1.user_id) AS customer_count
FROM tab t1
JOIN tab t2 ON t1.user_id = t2.user_id AND t1.product_id < t2.product_id
GROUP BY t1.product_id, t2.product_id
HAVING customer_count > 2
ORDER BY customer_count DESC, product1_id, product2_id;
