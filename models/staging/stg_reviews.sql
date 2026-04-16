with source as (

    select review_payload
    from {{ source('raw', 'reviews_json') }}

),

flattened as (

    select
        f.value:product_id::number as product_id,
        f.value:rating::number as rating,
        f.value:review_text::string as review_text,
        f.value:timestamp::timestamp as review_timestamp
    from source,
    lateral flatten(input => review_payload) f

)

select
    product_id,
    rating,
    review_text,
    review_timestamp
from flattened
where product_id is not null