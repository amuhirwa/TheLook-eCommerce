with order_items as (
    select * from {{ ref('stg_order_items') }}
),
products as (
    select * from {{ ref('stg_products') }}
)

select
    oi.order_item_id,
    oi.order_id,
    oi.user_id,
    oi.product_id,
    oi.sale_price as gross_revenue,
    p.cost as cogs,
    oi.sale_price - p.cost as margin
from order_items oi
left join products p on oi.product_id = p.product_id
