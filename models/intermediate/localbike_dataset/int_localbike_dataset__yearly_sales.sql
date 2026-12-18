select 
    year,
    sum(total_sales) as sales_year,
    lag(sum(total_sales), 1) over(order by year) as sales_previous_year
  from {{ ref('int_localbike_dataset__monthly_sales')}}
  group by year