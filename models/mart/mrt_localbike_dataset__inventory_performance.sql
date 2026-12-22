
with inventory_base as (
    select *
    from {{ ref('int_localbike_dataset__inventory') }}
),

inventory_metrics as (
    select
        *,

        round(stock_quantity * list_price, 2 ) as estimated_stock_value,

        rank() over (partition by store_id  order by stock_quantity desc) as store_stock_rank,

        rank() over (order by stock_quantity desc ) as global_stock_rank

    from inventory_base

),

final as (

    select
        -- Store dimensions
        store_id,
        store_name,

        -- Product dimensions
        product_id,
        product_name,
        brand_name,
        category_name,

        -- Inventory metrics
        stock_quantity,
        list_price,
        estimated_stock_value,

        -- Inventory rankings
        store_stock_rank,
        global_stock_rank,

        -- Stock contribution
        round(100 * safe_divide(estimated_stock_value, sum(estimated_stock_value) over ()), 2) as stock_value_share_pct,

        round(100 * safe_divide(estimated_stock_value, sum(estimated_stock_value) over (partition by store_id)), 2) as store_stock_value_share_pct

    from inventory_metrics

)

select *
from final
