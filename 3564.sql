WITH sale AS (
    SELECT 
        s.product_id,
        s.sale_date,
        s.quantity,
        (s.quantity * s.price) AS revenue,
        p.category
    FROM sales s
    JOIN products p ON p.product_id = s.product_id
),
fal AS (
    SELECT 
        'Fall' AS season,
        category,
        SUM(quantity) AS total_quantity,
        SUM(revenue) AS total_revenue
    FROM sale
    WHERE MONTH(sale_date) IN (9, 10, 11)
    GROUP BY category
    ORDER BY total_quantity DESC, total_revenue DESC
    LIMIT 1
),
summ AS (
    SELECT 
        'Summer' AS season,
        category,
        SUM(quantity) AS total_quantity,
        SUM(revenue) AS total_revenue
    FROM sale
    WHERE MONTH(sale_date) IN (6, 7, 8)
    GROUP BY category
    ORDER BY total_quantity DESC, total_revenue DESC
    LIMIT 1
),
spr AS (
    SELECT 
        'Spring' AS season,
        category,
        SUM(quantity) AS total_quantity,
        SUM(revenue) AS total_revenue
    FROM sale
    WHERE MONTH(sale_date) IN (3, 4, 5)
    GROUP BY category
    ORDER BY total_quantity DESC, total_revenue DESC
    LIMIT 1
),
win AS (
    SELECT 
        'Winter' AS season,
        category,
        SUM(quantity) AS total_quantity,
        SUM(revenue) AS total_revenue
    FROM sale
    WHERE MONTH(sale_date) IN (12, 1, 2)
    GROUP BY category
    ORDER BY total_quantity DESC, total_revenue DESC
    LIMIT 1
)
SELECT * FROM fal
UNION ALL
SELECT * FROM spr
UNION ALL
SELECT * FROM summ
UNION ALL
SELECT * FROM win;
