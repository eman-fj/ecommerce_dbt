with customer_metrics as (

    select
        customer_id,
        count(order_id) as total_orders,
        sum(total_amount) as total_spent,
        avg(total_amount) as avg_order_value
    from {{ ref('stg_orders') }}
    group by customer_id

)

select *,
    case
        when total_spent < 100 then 'low'
        when total_spent < 500 then 'medium'
        when total_spent < 1000 then 'high'
        else 'vip'
    end as loyalty_tier
from customer_metrics