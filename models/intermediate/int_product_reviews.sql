select
    product_id,
    avg(rating) as avg_rating,
    count(*) as total_reviews
from {{ ref('stg_reviews') }}
group by product_id