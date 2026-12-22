with completed_orders as (

    select
        o.order_id,
        o.staff_id,
        o.store_id,
        sum(
            oi.quantity * oi.list_price * (1 - oi.discount)
        ) as order_total

    from {{ ref('stg_localbike_dataset__orders') }} o

    inner join {{ ref('stg_localbike_dataset__order_items') }} oi
        on o.order_id = oi.order_id

    where o.order_status_label = 'completed'

    group by
        o.order_id,
        o.staff_id,
        o.store_id

),

staff_sales as (

    select
        staff_id,
        store_id,
        count(order_id) as total_orders,
        sum(order_total) as total_sales,
        avg(order_total) as average_basket

    from completed_orders

    group by
        staff_id,
        store_id

),

staff_performance as (

    select
        s.staff_id,
        s.first_name,
        s.last_name,
        s.email,
        s.active,
        s.manager_id,
        st.store_id,
        st.store_name,

        coalesce(ss.total_orders, 0) as total_orders,
        coalesce(ss.total_sales, 0) as total_sales,
        coalesce(ss.average_basket, 0) as average_basket,

        rank() over (
            partition by st.store_id
            order by coalesce(ss.total_sales, 0) desc
        ) as staff_sales_rank,

        safe_divide(
            coalesce(ss.total_sales, 0),
            sum(coalesce(ss.total_sales, 0)) over (
                partition by st.store_id
            )
        ) * 100 as store_sales_share

    from {{ ref('stg_localbike_dataset__staffs') }} s

    left join staff_sales ss
        on s.staff_id = ss.staff_id

    left join {{ ref('stg_localbike_dataset__stores') }} st
        on s.store_id = st.store_id

)

select *
from staff_performance