with customers as (
    select * 
    from {{ ref('stg_customers')}}
),

orders as (
    select *
    from {{ ref('stg_orders')}}
),

final as (
    select c.customer_id,
    c.customer_name,
    c.email,
    count(order_id) as total_orders,
    sum(amount) as lifetime_value
from customers c
left join orders o 
on c.customer_id = o.customer_id
group by 1,2,3 
)

select * from final 