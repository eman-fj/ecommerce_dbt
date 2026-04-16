select
    order_id,
    customer_id,
    product_id,
    order_timestamp,
    quantity,
    unit_price,
    quantity * unit_price as total_amount,
    order_status
from {{ source('raw', 'orders') }}