select
    date_trunc('day', order_timestamp) as order_day,
    sum(total_amount) as daily_revenue,
    count(order_id) as total_orders
from {{ ref('stg_orders') }}
group by 1
order by 1