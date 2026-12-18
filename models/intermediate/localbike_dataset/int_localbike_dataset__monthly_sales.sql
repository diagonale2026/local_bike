with A as (
select
    month, 
    total_orders as monthly_total_orders,
    total_sales as monthly_total_sales,
    lag(total_sales, 1) over(order by month) as sales_previous_month
from {{ ref('int_localbike_dataset__sales')}}
)
select
    month, 
    monthly_total_orders,
    round(monthly_total_sales / monthly_total_orders, 2) as monthly_avg_basket,
    round(100 * (total_sales - sales_previous_month) / sales_previous_month, 2) as monthly_progression
from A

