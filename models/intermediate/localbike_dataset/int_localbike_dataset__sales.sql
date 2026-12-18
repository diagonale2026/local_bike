  select
    date_trunc(order_date, month) as month,
    extract(year from order_date) as year,
    concat(cast(extract(year from order_date) as string), '-T', cast(extract(quarter from order_date) as string)) as quarter,
    count(distinct o.order_id) as total_orders,
    round(sum(oi.quantity * oi.list_price * (1 - oi.discount)),2) as total_sales
  from 
    {{ref('stg_localbike_dataset__orders')}} o
    left join 
    {{ref('stg_localbike_dataset__order_items')}} oi
    on o.order_id = oi.order_id
  group by month, year, quarter