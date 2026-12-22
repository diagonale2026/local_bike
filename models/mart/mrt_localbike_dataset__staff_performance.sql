
-- Identification des commandes finalisées et calcul de leur montant
with completed_orders as (
    select
        o.order_id,
        o.staff_id,
        o.store_id,

        -- Calcul du montant total de chaque commande après remise
        sum(
            oi.quantity * oi.list_price * (1 - oi.discount)
        ) as order_total

    -- Jointure entre les commandes et leurs lignes de produits
    from {{ ref('stg_localbike_dataset__orders') }} o
    inner join {{ ref('stg_localbike_dataset__order_items') }} oi
        on o.order_id = oi.order_id

    -- Conservation des commandes finalisées
    where o.order_status_label = 'completed'

    -- Regroupement par commande, employé et magasin
    group by
        o.order_id,
        o.staff_id,
        o.store_id
),

-- Calcul des performances commerciales par employé et magasin
staff_sales as (
    select
        staff_id,
        store_id,

        -- Nombre de commandes réalisées
        count(order_id) as total_orders,

        -- Chiffre d'affaires total généré
        sum(order_total) as total_sales,

        -- Panier moyen des commandes
        avg(order_total) as average_basket

    from completed_orders

    -- Regroupement des ventes par employé et magasin
    group by
        staff_id,
        store_id
),

-- Analyse et classement des performances des employés
staff_performance as (
    select
        -- Informations sur les employés
        s.staff_id,
        s.first_name,
        s.last_name,
        s.email,
        s.active,
        s.manager_id,

        -- Informations sur les magasins
        st.store_id,
        st.store_name,

        -- Indicateurs commerciaux (0 si aucune vente)
        coalesce(ss.total_orders, 0) as total_orders,
        coalesce(ss.total_sales, 0) as total_sales,
        coalesce(ss.average_basket, 0) as average_basket,

        -- Classement des employés selon leur chiffre d'affaires
        -- au sein de chaque magasin
        rank() over (
            partition by st.store_id
            order by coalesce(ss.total_sales, 0) desc
        ) as staff_sales_rank,

        -- Part du chiffre d'affaires de chaque employé
        -- dans le chiffre d'affaires total de son magasin (%)
        safe_divide(
            coalesce(ss.total_sales, 0),
            sum(coalesce(ss.total_sales, 0)) over (
                partition by st.store_id
            )
        ) * 100 as store_sales_share

    -- Table des employés
    from {{ ref('stg_localbike_dataset__staffs') }} s

    -- Jointure avec les performances commerciales
    -- LEFT JOIN conserve les employés sans vente
    left join staff_sales ss
        on s.staff_id = ss.staff_id

    -- Récupération des informations des magasins
    left join {{ ref('stg_localbike_dataset__stores') }} st
        on s.store_id = st.store_id
)

-- Résultat final : performances et classement des employés
select *
from staff_performance
