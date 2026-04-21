with source as (
    select * from {{ source('thelook_ecommerce', 'users') }}
)
select
    id as user_id,
    first_name,
    last_name,
    email,
    age,
    gender,
    state,
    street_address,
    postal_code,
    city,
    trim(country) as country,
    latitude,
    longitude,
    traffic_source,
    cast(created_at as timestamp) as created_at
from source
where id is not null
