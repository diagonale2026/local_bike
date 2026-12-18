with A as (
select 
    year,
    sum(total_orders) as yearly_total_orders,
    sum(total_sales) as yearly_total_sales,
    lag(sum(total_sales), 1) over(order by year) as yearly_previous_total_sales
  from {{ ref('int_localbike_dataset__sales')}}
  group by year
)
select 
    year,
    yearly_total_orders,
    round(100 * (yearly_total_sales - yearly_previous_total_sales) / yearly_previous_total_sales, 2) as annual_progression,
    round(yearly_total_sales / yearly_total_orders, 2) as yearly_avg_basket
from A
