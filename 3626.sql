WITH vishal AS (
    SELECT store_id
    FROM inventory
    GROUP BY store_id
    HAVING COUNT(*) > 2
),
maxp AS (
    SELECT 
        p.store_id, 
        p.product_name, 
        p.price, 
        p.quantity
    FROM inventory p
    WHERE p.price = (SELECT MAX(price) FROM inventory WHERE store_id = p.store_id)
      AND p.store_id IN (SELECT * FROM vishal)
),
minp AS (
    SELECT 
        p.store_id, 
        p.product_name, 
        p.price, 
        p.quantity
    FROM inventory p
    WHERE p.price = (SELECT MIN(price) FROM inventory WHERE store_id = p.store_id)
      AND p.store_id IN (SELECT * FROM vishal)
)
SELECT 
    s.*,
    maxp.product_name AS most_exp_product,
    minp.product_name AS cheapest_product,
    ROUND(minp.quantity / maxp.quantity, 2) AS imbalance_ratio
FROM stores s
JOIN minp ON s.store_id = minp.store_id
JOIN maxp ON s.store_id = maxp.store_id
HAVING imbalance_ratio > 1
ORDER BY imbalance_ratio DESC, store_name;
