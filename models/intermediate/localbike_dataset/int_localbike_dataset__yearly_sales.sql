with yearly_sales as (
select 
    store_id,
    year,
    sum(total_orders) as yearly_total_orders,
    sum(total_sales) as yearly_total_sales
from {{ ref('int_localbike_dataset__sales')}}
group by year, store_id
),
with_previous as (
select  *,
        lag(yearly_total_sales, 1) over(partition by store_id order by year) as yearly_previous_total_sales
from yearly_sales
)
select 
    store_id,
    year,
    yearly_total_orders,
    round(yearly_total_sales, 2) as yearly_total_sales,
    yearly_previous_total_sales,
    round(100 * safe_divide((yearly_total_sales - yearly_previous_total_sales) , yearly_previous_total_sales), 2) as yearly_sales_growth_pct,
    round(100 * safe_divide(yearly_total_sales , sum(yearly_total_sales) over(partition by year)), 2) as yearly_sales_share_pct,
    round(safe_divide(yearly_total_sales , yearly_total_orders), 2) as yearly_avg_basket,
    rank() over (partition by year order by yearly_total_sales desc) as yearly_store_rank
from with_previous