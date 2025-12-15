WITH monthly_orders AS (
   
    SELECT
        c.customer_state,
        DATE_TRUNC('month', o.order_purchase_timestamp) AS order_month,
        COUNT(DISTINCT o.order_id) AS order_count
    FROM olist_orders_dataset o
    JOIN olist_customers_dataset c
        ON o.customer_id = c.customer_id
    WHERE EXTRACT(YEAR FROM o.order_purchase_timestamp) = 2017
    GROUP BY
        c.customer_state,
        DATE_TRUNC('month', o.order_purchase_timestamp)
),

nov_dec_orders AS (
    -- Step 2: Extract Nov & Dec order counts per state
    SELECT
        customer_state,
        SUM(CASE WHEN order_month = '2017-11-01' THEN order_count ELSE 0 END) AS nov_orders,
        SUM(CASE WHEN order_month = '2017-12-01' THEN order_count ELSE 0 END) AS dec_orders
    FROM monthly_orders
    GROUP BY customer_state
),

strong_finish_states AS (
   
    SELECT
        customer_state
    FROM nov_dec_orders
    WHERE nov_orders > 0
      AND (dec_orders - nov_orders) / nov_orders > 0.05
),

state_category_revenue AS (
  
    SELECT
        c.customer_state,
        p.product_category_name,
        SUM(oi.price) AS total_revenue
    FROM olist_orders_dataset o
    JOIN olist_customers_dataset c
        ON o.customer_id = c.customer_id
    JOIN olist_order_items_dataset oi
        ON o.order_id = oi.order_id
    JOIN olist_products_dataset p
        ON oi.product_id = p.product_id
    WHERE EXTRACT(YEAR FROM o.order_purchase_timestamp) = 2017
      AND c.customer_state IN (
          SELECT customer_state FROM strong_finish_states
      )
    GROUP BY
        c.customer_state,
        p.product_category_name
)


SELECT
    customer_state,
    product_category_name,
    total_revenue
FROM (
    SELECT
        customer_state,
        product_category_name,
        total_revenue,
        RANK() OVER (
            PARTITION BY customer_state
            ORDER BY total_revenue DESC
        ) AS rnk
    FROM state_category_revenue
) ranked
WHERE rnk <= 3
ORDER BY customer_state, rnk;
