with monthly_sales as (
select
    store_id,
    month, 
    sum(total_orders) as monthly_total_orders,
    sum(total_sales) as monthly_total_sales
from {{ ref('int_localbike_dataset__sales')}}
group by month, store_id
),
with_previous as (
select *,
    lag(monthly_total_sales, 1) over(partition by store_id order by month) as monthly_previous_total_sales
from monthly_sales
)
select
    store_id,
    month, 
    monthly_total_orders,
    monthly_total_sales,
    monthly_previous_total_sales,
    round(safe_divide(monthly_total_sales , monthly_total_orders), 2) as monthly_avg_basket,
    round(100 * safe_divide((monthly_total_sales - monthly_previous_total_sales) , monthly_previous_total_sales), 2) as monthly_sales_growth_pct,
    round(100 * safe_divide(monthly_total_sales , sum(monthly_total_sales) over(partition by month)), 2) as monthly_sales_share_pct,
    rank() over (partition by month order by monthly_total_sales desc) as monthly_store_rank
from with_previous
