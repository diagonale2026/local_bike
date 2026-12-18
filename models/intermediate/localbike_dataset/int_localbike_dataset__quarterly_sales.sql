select
  quarter, 
  sum(total_sales) as sales_quarter,
  lag(sum(total_sales), 1) over(order by quarter) as sales_previous_quarter
from {{ref('int_localbike_dataset__monthly_sales')}}
group by quarter
