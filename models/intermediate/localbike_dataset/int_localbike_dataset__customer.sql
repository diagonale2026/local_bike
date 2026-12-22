
-- Synthèse des indicateurs de ventes par client
with customer_sales as (
    select
        -- Informations client
        s.customer_id,
        c.first_name,
        c.last_name,
        c.city,
        c.state,

        -- Indicateurs commerciaux
        s.total_orders,
        s.total_sales,

        -- Première et dernière date d'achat
        min(date(s.order_date)) as first_order_date,
        max(date(s.order_date)) as last_order_date

    -- Jointure entre les ventes et les clients
    from {{ref('int_localbike_dataset__sales')}} s
    join {{ref('stg_localbike_dataset__customers')}} c
        on s.customer_id = c.customer_id

    -- Regroupement par client
    group by
        s.customer_id,
        c.first_name,
        c.last_name,
        c.city,
        c.state,
        s.total_orders,
        s.total_sales
)

-- Calcul des indicateurs complémentaires
select
    customer_id,
    first_name,
    last_name,
    city,
    state,
    total_orders,
    total_sales,
    first_order_date,
    last_order_date,

    -- Calcul du panier moyen
    round(safe_divide(total_sales, total_orders), 2) as avg_basket,

    -- Récence en jours par rapport au dernier achat global
    date_diff(max(last_order_date) over (), last_order_date, day) as recency_days

from customer_sales
