{{ config(materialized='incremental', unique_key='order_item_id') }}

with order_items as (
    select * from {{ ref('int_order_items_joined') }}
),
orders as (
    select * from {{ ref('stg_orders') }}
)

select
    oi.order_item_id,
    oi.order_id,
    oi.user_id,
    oi.product_id,
    oi.gross_revenue as sale_price,
    oi.cogs as cost_of_goods_sold,
    oi.margin,
    o.created_at as order_created_at
from order_items oi
left join orders o on oi.order_id = o.order_id

{% if is_incremental() %}

  where o.created_at > (select max(order_created_at) from {{ this }})

{% endif %}
