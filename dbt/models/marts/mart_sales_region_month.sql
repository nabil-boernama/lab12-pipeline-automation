select
    strftime(f.date_key, '%Y-%m') as ym,
    c.region,
    count(distinct f.order_id) as total_orders,
    sum(f.quantity) as total_quantity,
    sum(f.total_amount) as revenue
from {{ ref('fact_sales') }} f
join {{ ref('dim_customer') }} c
    on f.customer_id = c.customer_id
group by 1, 2
order by 1, revenue desc