WITH customer_lifetime AS (
    SELECT
        c.customer_unique_id,
        COUNT(DISTINCT o.order_id) AS total_orders,
        SUM(oi.price) AS total_spend
    FROM olist_customers_dataset c
    JOIN olist_orders_dataset o
        ON c.customer_id = o.customer_id
    JOIN olist_order_items_dataset oi
        ON o.order_id = oi.order_id
    GROUP BY c.customer_unique_id
),

customer_segment AS (
   
    SELECT
        customer_unique_id,
        CASE
            WHEN total_orders >= 2 THEN 'High-Value'
            WHEN total_orders = 1 AND total_spend < 100 THEN 'Low-Value'
        END AS customer_type
    FROM customer_lifetime
    WHERE total_orders >= 2
       OR (total_orders = 1 AND total_spend < 100)
),

ranked_orders AS (
  
    SELECT
        c.customer_unique_id,
        o.order_id,
        ROW_NUMBER() OVER (
            PARTITION BY c.customer_unique_id
            ORDER BY o.order_purchase_timestamp
        ) AS rn
    FROM olist_customers_dataset c
    JOIN olist_orders_dataset o
        ON c.customer_id = o.customer_id
),

first_orders AS (
   
    SELECT
        customer_unique_id,
        order_id
    FROM ranked_orders
    WHERE rn = 1
),

first_order_categories AS (
   
    SELECT
        fo.customer_unique_id,
        p.product_category_name
    FROM first_orders fo
    JOIN olist_order_items_dataset oi
        ON fo.order_id = oi.order_id
    JOIN olist_products_dataset p
        ON oi.product_id = p.product_id
),

category_counts AS (
    
    SELECT
        cs.customer_type,
        foc.product_category_name,
        COUNT(*) AS purchase_count
    FROM first_order_categories foc
    JOIN customer_segment cs
        ON foc.customer_unique_id = cs.customer_unique_id
    GROUP BY cs.customer_type, foc.product_category_name
)


SELECT
    customer_type,
    product_category_name,
    purchase_count
FROM (
    SELECT
        customer_type,
        product_category_name,
        purchase_count,
        RANK() OVER (
            PARTITION BY customer_type
            ORDER BY purchase_count DESC
        ) AS rnk
    FROM category_counts
) ranked
WHERE rnk <= 3
ORDER BY customer_type, rnk;
