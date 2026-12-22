    select
        -- Customer dimensions
        customer_id,
        first_name,
        last_name,
        city,
        state,
        -- Customer sales performance
        total_orders,
        total_sales,
        avg_basket,
        -- Customer purchase history
        first_order_date,
        last_order_date,
        recency_days,
        -- Customer ranking
        rank() over (order by total_sales desc) as customer_sales_rank,
        rank() over (order by total_orders desc) as customer_frequency_rank,
        -- Customer revenue contribution
        round(100 * safe_divide(total_sales,sum(total_sales) over ()), 2 ) as customer_sales_share_pct,
        -- Customer classification
        case
            when total_orders = 0 then 'No Purchase'
            else 'Purchasing Customer'
        end as customer_status

    from {{ ref('int_localbike_dataset__customer') }}
