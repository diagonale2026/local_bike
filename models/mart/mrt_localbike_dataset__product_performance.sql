
-- Synthèse des ventes par produit
with product_summery as (
    select
        -- Informations sur les produits
        p.product_id,
        p.product_name,
        b.brand_name,
        c.category_name,

        -- Indicateurs de ventes
        sum(oi.quantity) as total_quantity,
        sum((oi.quantity * oi.list_price) * (1 - oi.discount)) as total_sales,

        -- Prix moyen net après remise
        safe_divide(
            sum((oi.quantity * oi.list_price) * (1 - oi.discount)),
            sum(oi.quantity)
        ) as avg_net_price

    -- Jointure des ventes avec les tables de référence
    from {{ ref('stg_localbike_dataset__order_items') }} oi
    join {{ ref('stg_localbike_dataset__products') }} p
        on oi.product_id = p.product_id
    join {{ ref('stg_localbike_dataset__categories') }} c
        on c.category_id = p.category_id
    join {{ ref('stg_localbike_dataset__brands') }} b
        on b.brand_id = p.brand_id
    join {{ ref('stg_localbike_dataset__orders') }} o
        on o.order_id = oi.order_id

    -- Conservation des commandes finalisées
    where o.order_status_label = 'completed'

    -- Regroupement des ventes par produit, marque et catégorie
    group by
        p.product_id,
        p.product_name,
        b.brand_name,
        c.category_name
),

-- Calcul des classements et des parts de chiffre d'affaires
B as (
    select
        -- Arrondi du chiffre d'affaires et du prix moyen net
        * replace(
            round(total_sales, 2) as total_sales,
            round(avg_net_price, 2) as avg_net_price
        ),

        -- Classement des meilleures et moins bonnes ventes
        rank() over (order by total_sales desc) as top_rank,
        rank() over (order by total_sales asc) as flop_rank,

        -- Part du chiffre d'affaires par catégorie (%)
        round(
            100 * safe_divide(
                sum(total_sales) over (partition by category_name),
                sum(total_sales) over ()
            ), 2
        ) as category_share_pct,

        -- Part du chiffre d'affaires par marque (%)
        round(
            100 * safe_divide(
                sum(total_sales) over (partition by brand_name),
                sum(total_sales) over ()
            ), 2
        ) as brand_share_pct,

        -- Identification des produits chers à faible volume de ventes
        -- Prix dans le quartile supérieur et quantité dans le quartile inférieur
        ntile(4) over (order by avg_net_price) = 4
        and ntile(4) over (order by total_quantity) = 1
        as is_pricey_slow_seller

    from product_summery
)

-- Segmentation commerciale des produits
select
    *,

    case
        when top_rank <= 10 then 'Top 10'
        when flop_rank <= 10 then 'Bottom 10'
        when is_pricey_slow_seller then 'Pricey Slow Seller'
        else 'Regular Product'
    end as product_segment

from B
