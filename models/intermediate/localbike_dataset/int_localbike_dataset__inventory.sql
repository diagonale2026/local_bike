
with inventory_base as (

    select
        s.store_id,
        st.store_name,

        s.product_id,
        p.product_name,
        b.brand_name,
        c.category_name,

        s.quantity as stock_quantity,
        p.list_price

    from {{ ref('stg_localbike_dataset__stocks') }} s

    left join {{ ref('stg_localbike_dataset__stores') }} st
        on s.store_id = st.store_id

    left join {{ ref('stg_localbike_dataset__products') }} p
        on s.product_id = p.product_id

    left join {{ ref('stg_localbike_dataset__brands') }} b
        on p.brand_id = b.brand_id

    left join {{ ref('stg_localbike_dataset__categories') }} c
        on p.category_id = c.category_id

)

select *
from inventory_base
