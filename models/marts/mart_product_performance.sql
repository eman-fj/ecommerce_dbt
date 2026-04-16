with sales as (

    select * from {{ ref('int_product_sales') }}

),

reviews as (

    select * from {{ ref('int_product_reviews') }}

),

products as (

    select * from {{ ref('stg_products') }}

)

select
    p.product_id,
    p.product_name,
    s.total_revenue,
    s.total_orders,
    r.avg_rating,
    r.total_reviews
from products p
left join sales s on p.product_id = s.product_id
left join reviews r on p.product_id = r.product_id