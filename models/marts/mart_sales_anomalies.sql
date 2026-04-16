with base as (

    select
        order_day,
        daily_revenue,
        avg(daily_revenue) over () as avg_rev,
        stddev(daily_revenue) over () as std_rev
    from {{ ref('mart_sales_trends') }}

)

select *,
    case
        when daily_revenue > avg_rev + 2 * std_rev then 'spike'
        when daily_revenue < avg_rev - 2 * std_rev then 'drop'
        else 'normal'
    end as anomaly_flag
from base