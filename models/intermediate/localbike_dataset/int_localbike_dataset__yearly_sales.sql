
with yearly_sales as (
    -- Agrégation des ventes annuelles par magasin
    select 
        store_id,
        year,
        sum(total_orders) as yearly_total_orders, -- Nombre total de commandes
        sum(total_sales) as yearly_total_sales -- Chiffre d'affaires annuel
    from {{ ref('int_localbike_dataset__sales')}}
    group by year, store_id
),

with_previous as (
    -- Récupération du chiffre d'affaires de l'année précédente
    select *,
        lag(yearly_total_sales, 1) over(
            partition by store_id 
            order by year
        ) as yearly_previous_total_sales
    from yearly_sales
)

-- Calcul des indicateurs de performance annuelle par magasin
select 
    store_id,
    year,
    yearly_total_orders,
    round(yearly_total_sales, 2) as yearly_total_sales, -- Chiffre d'affaires annuel arrondi

    -- Évolution du chiffre d'affaires par rapport à l'année précédente
    round(
        100 * safe_divide(
            (yearly_total_sales - yearly_previous_total_sales),
            yearly_previous_total_sales
        ), 2
    ) as yearly_sales_growth_pct,

    -- Part du magasin dans le chiffre d'affaires total de l'année
    round(
        100 * safe_divide(
            yearly_total_sales,
            sum(yearly_total_sales) over(partition by year)
        ), 2
    ) as yearly_sales_share_pct,

    -- Panier moyen annuel par commande
    round(
        safe_divide(yearly_total_sales, yearly_total_orders), 2
    ) as yearly_avg_basket,

    -- Classement des magasins selon leur chiffre d'affaires annuel
    rank() over (
        partition by year 
        order by yearly_total_sales desc
    ) as yearly_store_rank

from with_previous
