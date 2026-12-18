select
    month, 
    extract(year from month) as year,
    concat(cast(extract(year from month) as string), '-T', cast(extract(quarter from month) as string)) as quarter,
    total_sales,
    lag(total_sales, 1) over(order by month) as sales_previous_month
from {{ ref('int_localbike_dataset__sales')}}

