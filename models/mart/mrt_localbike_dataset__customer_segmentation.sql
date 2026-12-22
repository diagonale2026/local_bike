
with customer_base as (
    select *
    from {{ ref('int_localbike_dataset__customer') }}
),

-- Keep only customers with completed purchases
eligible_customers as (
    select *
    from customer_base
    where total_orders > 0
),

-- Calculate RFM scores using quintiles
rfm_scoring as (
    select
        customer_id,
        -- Recency: lower number of days = better score
        ntile(5) over (order by recency_days desc, customer_id) as recency_score,
        -- Frequency: higher number of orders = better score
        ntile(5) over (order by total_orders asc, customer_id) as frequency_score,
        -- Monetary: higher revenue = better score
        ntile(5) over (order by total_sales asc, customer_id) as monetary_score
    from eligible_customers
),
-- Combine customer information and RFM scores
customer_rfm as (
    select
        cb.*,
        rs.recency_score,
        rs.frequency_score,
        rs.monetary_score,
        concat(
            cast(rs.recency_score as string),
            cast(rs.frequency_score as string),
            cast(rs.monetary_score as string)
        ) as rfm_score
    from customer_base cb
    left join rfm_scoring rs on cb.customer_id = rs.customer_id
),

-- Assign business segments
customer_segmentation as (
    select
        *,
        case
            when total_orders = 0
            then 'No Purchase'

            when recency_score = 5 and frequency_score >= 4 and monetary_score >= 4
            then 'Champions'

            when frequency_score >= 4 and recency_score >= 3
            then 'Loyal Customers'

            when recency_score = 5 and frequency_score <= 2
            then 'New Customers'

            when recency_score >= 3 and frequency_score >= 2 and monetary_score >= 2
            then 'Potential Loyalists'

            when recency_score <= 2 and frequency_score >= 4 and monetary_score >= 4
            then 'At Risk - High Value'

            when recency_score <= 2 and frequency_score >= 3
            then 'Need Attention'

            when recency_score <= 2 and frequency_score <= 2 
            then 'Hibernating'

            else 'Promising'

        end as customer_segment

    from customer_rfm
)

select *
from customer_segmentation
