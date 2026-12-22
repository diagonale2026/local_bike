
-- Préparation de la base clients
with customer_base as (
    select *
    from {{ ref('int_localbike_dataset__customer') }}
),

-- Conservation des clients ayant effectué au moins un achat
eligible_customers as (
    select *
    from customer_base
    where total_orders > 0
),

-- Calcul des scores RFM sur 5 niveaux (quintiles)
rfm_scoring as (
    select
        customer_id,

        -- Récence : score élevé pour les achats récents
        ntile(5) over (order by recency_days desc, customer_id) as recency_score,

        -- Fréquence : score élevé pour les clients réguliers
        ntile(5) over (order by total_orders asc, customer_id) as frequency_score,

        -- Montant : score élevé pour les clients qui dépensent le plus
        ntile(5) over (order by total_sales asc, customer_id) as monetary_score

    from eligible_customers
),

-- Association des informations clients et des scores RFM
customer_rfm as (
    select
        cb.*,
        rs.recency_score,
        rs.frequency_score,
        rs.monetary_score,

        -- Combinaison des trois scores RFM
        concat(
            cast(rs.recency_score as string),
            cast(rs.frequency_score as string),
            cast(rs.monetary_score as string)
        ) as rfm_score

    from customer_base cb
    left join rfm_scoring rs
        on cb.customer_id = rs.customer_id
),

-- Attribution d'un segment marketing à chaque client
customer_segmentation as (
    select
        *,

        -- Classification des clients selon leurs scores RFM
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

-- Résultat final : clients avec leurs scores et segments RFM
select *
from customer_segmentation
