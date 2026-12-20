with quarterly_sales as (
select
  store_id,
  quarter, 
  sum(total_orders) as quarterly_total_orders,
  sum(total_sales) as quarterly_total_sales
from {{ref('int_localbike_dataset__sales')}}
group by quarter, store_id
),
with_previous as (
select *,
    left(quarter, 4) as year,
    lag((quarterly_total_sales), 1) over(partition by store_id order by quarter) as quarterly_previous_total_sales
from quarterly_sales
)
select
  store_id,
  quarter, 
  quarterly_total_orders,
  round(quarterly_total_sales, 2) as quarterly_total_sales,
  quarterly_previous_total_sales,
  round(safe_divide(quarterly_total_sales , quarterly_total_orders), 2) as quarterly_avg_basket,
  round(100 * safe_divide((quarterly_total_sales - quarterly_previous_total_sales) , quarterly_previous_total_sales), 2) as quarterly_sales_growth_pct,
  round(100 * safe_divide(quarterly_total_sales , sum(quarterly_total_sales) over(partition by quarter)), 2) as quarterly_sales_share_pct,
  rank() over (partition by quarter order by quarterly_total_sales desc) as quarterly_store_rank
from with_previous
