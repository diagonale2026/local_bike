
-- Calcul des indicateurs de ventes mensuelles par magasin
with monthly_sales as (
    select
        store_id,
        month,

        -- Nombre total de commandes et chiffre d'affaires mensuels
        sum(total_orders) as monthly_total_orders,
        sum(total_sales) as monthly_total_sales

    from {{ ref('int_localbike_dataset__sales') }}

    -- Regroupement des ventes par mois et magasin
    group by month, store_id
),

-- Récupération du chiffre d'affaires du mois précédent
with_previous as (
    select
        *,

        -- Ventes du mois précédent pour chaque magasin
        lag(monthly_total_sales, 1) over (
            partition by store_id
            order by month
        ) as monthly_previous_total_sales

    from monthly_sales
)

-- Calcul des indicateurs de performance mensuelle
select
    store_id,
    month,
    monthly_total_orders,
    monthly_total_sales,

    -- Calcul du panier moyen mensuel
    round(
        safe_divide(monthly_total_sales, monthly_total_orders), 2
    ) as monthly_avg_basket,

    -- Évolution du chiffre d'affaires par rapport au mois précédent (%)
    round(
        100 * safe_divide(
            monthly_total_sales - monthly_previous_total_sales,
            monthly_previous_total_sales
        ), 2
    ) as monthly_sales_growth_pct,

    -- Part du magasin dans les ventes totales du mois (%)
    round(
        100 * safe_divide(
            monthly_total_sales,
            sum(monthly_total_sales) over (partition by month)
        ), 2
    ) as monthly_sales_share_pct,

    -- Classement des magasins selon leur chiffre d'affaires mensuel
    rank() over (
        partition by month
        order by monthly_total_sales desc
    ) as monthly_store_rank

from with_previous
