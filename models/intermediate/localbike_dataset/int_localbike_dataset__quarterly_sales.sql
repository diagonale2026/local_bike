
with A as (
select
  quarter, 
  sum(total_orders) as quarterly_total_orders,
  sum(total_sales) as quarterly_total_sales,
  lag(sum(total_sales), 1) over(order by quarter) as quarterly_previous_total_sales,
from {{ref('int_localbike_dataset__sales')}}
group by quarter
)
select
  quarter, 
  quarterly_total_orders,
  round(quarterly_total_sales / quarterly_total_orders, 2) as quarterly_avg_basket,
  round(100 * (quarterly_total_sales - quarterly_previous_total_sales) / quarterly_previous_total_sales, 2) as quarterly_progression
from A
