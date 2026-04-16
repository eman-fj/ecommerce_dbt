select
    order_day,
    daily_revenue,
    avg(daily_revenue) over (
        order by order_day
        rows between 6 preceding and current row
    ) as rolling_7_day_avg
from {{ ref('mart_sales_trends') }}