{{ config(materialized='table') }}

with products as (
    select * from {{ ref('stg_products') }}
)

select
    product_id,
    name as product_name,
    category,
    brand,
    department,
    retail_price as current_retail_price
from products
