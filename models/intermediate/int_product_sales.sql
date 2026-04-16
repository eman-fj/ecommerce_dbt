select
    product_id,
    sum(total_amount) as total_revenue,
    count(order_id) as total_orders
from {{ ref('stg_orders') }}
group by product_id