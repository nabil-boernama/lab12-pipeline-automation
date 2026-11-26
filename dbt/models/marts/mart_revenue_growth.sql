with monthly_revenue as (
    select
        date_trunc('month', date_key) as month,
        sum(total_amount) as revenue
    from {{ ref('fact_sales') }}
    group by 1
),

previous_month as (
    select
        *,
        lag(revenue) over (
            order by month
        ) as previous_revenue
    from monthly_revenue
)

select
    strftime(month, '%Y-%m') as ym,
    revenue,
    previous_revenue,
    revenue - previous_revenue as revenue_change,
    round(
        (revenue - previous_revenue) * 100.0
        / nullif(previous_revenue, 0),
        2
    ) as growth_percentage
from previous_month
order by month