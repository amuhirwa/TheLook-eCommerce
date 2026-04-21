with source as (
    select * from {{ source('thelook_ecommerce', 'products') }}
)
select
    id as product_id,
    cost,
    initcap(category) as category,
    name,
    brand,
    retail_price,
    department,
    sku,
    distribution_center_id
from source
where id is not null
