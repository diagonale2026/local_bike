
-- Préparation de la base des stocks
with inventory_base as (
    select *
    from {{ ref('int_localbike_dataset__inventory') }}
),

-- Calcul des indicateurs et classements des stocks
inventory_metrics as (
    select
        *,

        -- Estimation de la valeur du stock par produit
        round(stock_quantity * list_price, 2) as estimated_stock_value,

        -- Classement des produits par quantité en stock dans chaque magasin
        rank() over (partition by store_id order by stock_quantity desc) as store_stock_rank,

        -- Classement global des produits par quantité en stock
        rank() over (order by stock_quantity desc) as global_stock_rank

    from inventory_base
),

-- Sélection des dimensions et indicateurs finaux
final as (
    select
        -- Informations sur les magasins
        store_id,
        store_name,

        -- Informations sur les produits
        product_id,
        product_name,
        brand_name,
        category_name,

        -- Indicateurs de stock
        stock_quantity,
        list_price,
        estimated_stock_value,

        -- Classements des stocks
        store_stock_rank,
        global_stock_rank,

        -- Part de chaque produit dans la valeur totale du stock (%)
        round(
            100 * safe_divide(
                estimated_stock_value,
                sum(estimated_stock_value) over ()
            ), 2
        ) as stock_value_share_pct,

        -- Part de chaque produit dans la valeur du stock de son magasin (%)
        round(
            100 * safe_divide(
                estimated_stock_value,
                sum(estimated_stock_value) over (partition by store_id)
            ), 2
        ) as store_stock_value_share_pct

    from inventory_metrics
)

-- Résultat final : analyse des stocks par produit et par magasin
select *
from final
