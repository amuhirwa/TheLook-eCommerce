with orders as (
    select * from {{ ref('stg_orders') }}
),
order_items as (
    select * from {{ ref('int_order_items_joined') }}
)

select
    o.user_id,
    min(o.created_at) as first_order_date,
    max(o.created_at) as most_recent_order_date,
    count(distinct o.order_id) as total_lifetime_orders,
    sum(oi.gross_revenue) as lifetime_spend
from orders o
left join order_items oi on o.order_id = oi.order_id
group by 1
