select
    product_id,
    avg(rating) as avg_rating,
    count(*) as review_count
from {{ ref('stg_reviews') }}
group by product_id