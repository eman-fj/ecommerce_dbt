with orders as (

    select * from {{ ref('stg_orders') }}

),

customers as (

    select * from {{ ref('stg_customers') }}

)

select
    o.order_id,
    o.customer_id,
    c.first_name,
    c.last_name,
    o.product_id,
    o.total_amount,
    o.order_timestamp
from orders o
join customers c
    on o.customer_id = c.customer_id