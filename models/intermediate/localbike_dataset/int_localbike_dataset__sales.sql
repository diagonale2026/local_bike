
-- Préparation des indicateurs de ventes par client et magasin
select
    -- Identifiants du client et du magasin
    o.customer_id,
    o.store_id,

    -- Date de commande et périodes d'analyse
    o.order_date,
    date_trunc(order_date, month) as month,
    extract(year from order_date) as year,

    -- Identification du trimestre au format année-Ttrimestre
    concat(
        cast(extract(year from order_date) as string),
        '-T',
        cast(extract(quarter from order_date) as string)
    ) as quarter,

    -- Nombre de commandes distinctes
    count(distinct o.order_id) as total_orders,

    -- Chiffre d'affaires total après remise
    round(
        sum(oi.quantity * oi.list_price * (1 - oi.discount)), 2
    ) as total_sales

-- Jointure entre les commandes et les produits commandés
from {{ ref('stg_localbike_dataset__orders') }} o
inner join {{ ref('stg_localbike_dataset__order_items') }} oi
    on o.order_id = oi.order_id

-- Conservation des commandes finalisées
where order_status_label = 'completed'

-- Regroupement des ventes par client, magasin et période
group by
    month,
    year,
    quarter,
    o.store_id,
    o.customer_id,
    o.order_date
