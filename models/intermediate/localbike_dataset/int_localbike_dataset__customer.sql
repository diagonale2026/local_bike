with customer_sales as (
    select
        s.customer_id,
        c.first_name,
        c.last_name,
        c.city,
        c.state,
        s.total_orders,
        s.total_sales,
        min(date(s.order_date)) as first_order_date,
        max(date(s.order_date)) as last_order_date
    from `databird-514310.dbt_tzizoua.int_localbike_dataset__sales` s
    join `databird-514310.dbt_tzizoua.stg_localbike_dataset__customers` c
        on s.customer_id = c.customer_id
    group by
        s.customer_id,
        c.first_name,
        c.last_name,
        c.city,
        c.state,
        s.total_orders,
        s.total_sales
)

select
    customer_id,
    first_name,
    last_name,
    city,
    state,
    total_orders,
    total_sales,
    first_order_date,
    last_order_date,
    round(safe_divide(total_sales, total_orders), 2) as avg_basket,
    date_diff(max(last_order_date) over (), last_order_date, day) as recency_days
from customer_sales