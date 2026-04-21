{{ config(materialized='table') }}

with users as (
    select * from {{ ref('stg_users') }}
),
user_history as (
    select * from {{ ref('int_user_order_history') }}
)

select
    u.user_id,
    u.first_name,
    u.last_name,
    u.email,
    u.age,
    case
        when u.age < 18 then 'Under 18'
        when u.age between 18 and 34 then '18-34'
        when u.age between 35 and 49 then '35-49'
        when u.age between 50 and 64 then '50-64'
        else '65+'
    end as age_group,
    u.country,
    u.state,
    u.created_at,
    h.first_order_date,
    h.most_recent_order_date,
    coalesce(h.total_lifetime_orders, 0) as total_lifetime_orders,
    coalesce(h.lifetime_spend, 0) as lifetime_spend
from users u
left join user_history h on u.user_id = h.user_id
