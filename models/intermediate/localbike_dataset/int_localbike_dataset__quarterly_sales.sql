
-- Calcul des indicateurs de ventes trimestrielles par magasin
with quarterly_sales as (
    select
        store_id,
        quarter,

        -- Nombre total de commandes et chiffre d'affaires trimestriels
        sum(total_orders) as quarterly_total_orders,
        sum(total_sales) as quarterly_total_sales

    from {{ ref('int_localbike_dataset__sales') }}

    -- Regroupement des ventes par trimestre et magasin
    group by quarter, store_id
),

-- Identification de l'année et récupération des ventes précédentes
with_previous as (
    select
        *,

        -- Extraction de l'année à partir du trimestre
        left(quarter, 4) as year,

        -- Chiffre d'affaires du trimestre précédent par magasin
        lag(quarterly_total_sales, 1) over (
            partition by store_id
            order by quarter
        ) as quarterly_previous_total_sales

    from quarterly_sales
)

-- Calcul des indicateurs de performance trimestrielle
select
    store_id,
    quarter,
    quarterly_total_orders,

    -- Chiffre d'affaires trimestriel
    round(quarterly_total_sales, 2) as quarterly_total_sales,

    -- Calcul du panier moyen trimestriel
    round(
        safe_divide(quarterly_total_sales, quarterly_total_orders), 2
    ) as quarterly_avg_basket,

    -- Évolution du chiffre d'affaires par rapport au trimestre précédent (%)
    round(
        100 * safe_divide(
            quarterly_total_sales - quarterly_previous_total_sales,
            quarterly_previous_total_sales
        ), 2
    ) as quarterly_sales_growth_pct,

    -- Part du magasin dans les ventes totales du trimestre (%)
    round(
        100 * safe_divide(
            quarterly_total_sales,
            sum(quarterly_total_sales) over (partition by quarter)
        ), 2
    ) as quarterly_sales_share_pct,

    -- Classement des magasins selon leur chiffre d'affaires trimestriel
    rank() over (
        partition by quarter
        order by quarterly_total_sales desc
    ) as quarterly_store_rank

from with_previous
