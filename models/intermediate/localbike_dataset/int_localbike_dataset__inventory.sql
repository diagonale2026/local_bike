
-- Préparation des données de stock par magasin et produit
with inventory_base as (
    select
        -- Informations sur les magasins
        s.store_id,
        st.store_name,

        -- Informations sur les produits
        s.product_id,
        p.product_name,
        b.brand_name,
        c.category_name,

        -- Quantité en stock et prix de vente
        s.quantity as stock_quantity,
        p.list_price

    -- Table des stocks
    from {{ ref('stg_localbike_dataset__stocks') }} s

    -- Récupération du nom du magasin
    left join {{ ref('stg_localbike_dataset__stores') }} st
        on s.store_id = st.store_id

    -- Récupération des informations produits
    left join {{ ref('stg_localbike_dataset__products') }} p
        on s.product_id = p.product_id

    -- Récupération de la marque du produit
    left join {{ ref('stg_localbike_dataset__brands') }} b
        on p.brand_id = b.brand_id

    -- Récupération de la catégorie du produit
    left join {{ ref('stg_localbike_dataset__categories') }} c
        on p.category_id = c.category_id
)

-- Résultat final : stock disponible par produit et magasin
select *
from inventory_base
