with product_summery as (
select 
p.product_id,
p.product_name,
b.brand_name,
c.category_name,
sum(oi.quantity) as total_quantity,
sum((oi.quantity*oi.list_price)*(1-oi.discount)) as total_sales,
safe_divide(sum((oi.quantity*oi.list_price)*(1-oi.discount)),sum(oi.quantity)) as avg_net_price
from {{ref('stg_localbike_dataset__order_items')}} oi
join {{ref('stg_localbike_dataset__products')}} p on oi.product_id = p.product_id
join {{ref('stg_localbike_dataset__categories')}} c on c.category_id = p.category_id
join {{ref('stg_localbike_dataset__brands')}} b on b.brand_id = p.brand_id
join {{ref('stg_localbike_dataset__orders')}} o on o.order_id = oi.order_id
where o.order_status_label = 'completed'
group by 
p.product_id,
p.product_name,
b.brand_name,
c.category_name
), 
B as (
select
* replace(round(total_sales,2) as total_sales, round(avg_net_price,2) as avg_net_price),
rank() over(order by total_sales desc) as top_rank,
rank() over(order by total_sales asc) as flop_rank,
round(100 * safe_divide(sum(total_sales) over (partition by category_name), sum(total_sales) over ()), 2) as category_share_pct,
round(100 * safe_divide(sum(total_sales) over (partition by brand_name), sum(total_sales) over ()), 2) as brand_share_pct,
ntile(4) over (order by avg_net_price) = 4 and ntile(4) over (order by total_quantity) = 1 as is_pricey_slow_seller
from product_summery
)
select
*,
case 
    when top_rank <= 10 then 'Top 10'
    when flop_rank <= 10 then 'Bottom 10'
    when is_pricey_slow_seller then 'Pricey Slow Seller'
    else 'Regular Product'
    end as product_segment

from B