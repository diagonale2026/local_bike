
-- Regroupement des ventes mensuelles, trimestrielles et annuelles
with unioned as (

    -- Indicateurs de ventes mensuelles
    select
        'month' as periode_type,
        cast(month as string) as periode,
        store_id,
        monthly_total_orders as total_orders,
        monthly_total_sales as total_sales,
        -- monthly_previous_total_sales as previous_total_sales,
        monthly_avg_basket as avg_basket,
        monthly_sales_growth_pct as sales_growth_pct,
        monthly_sales_share_pct as sales_share_pct,
        monthly_store_rank as store_rank

    from {{ ref('int_localbike_dataset__monthly_sales') }}

    union all

    -- Indicateurs de ventes trimestrielles
    select
        'quarter' as periode_type,
        cast(quarter as string) as periode,
        store_id,
        quarterly_total_orders,
        quarterly_total_sales,
        -- quarterly_previous_total_sales,
        quarterly_avg_basket,
        quarterly_sales_growth_pct,
        quarterly_sales_share_pct,
        quarterly_store_rank

    from {{ ref('int_localbike_dataset__quarterly_sales') }}

    union all

    -- Indicateurs de ventes annuelles
    select
        'year' as periode_type,
        cast(year as string) as periode,
        store_id,
        yearly_total_orders,
        yearly_total_sales,
        yearly_avg_basket,
        yearly_sales_growth_pct,
        yearly_sales_share_pct,
        yearly_store_rank

    from {{ ref('int_localbike_dataset__yearly_sales') }}
)

-- Ajout du nom du magasin aux indicateurs de ventes
select
    u.periode_type,
    u.periode,
    u.store_id,
    s.store_name,

    -- Indicateurs commerciaux et classements
    u.total_orders,
    u.total_sales,
    u.avg_basket,
    u.sales_growth_pct,
    u.sales_share_pct,
    u.store_rank

from unioned u

-- Jointure avec la table des magasins
left join {{ ref('stg_localbike_dataset__stores') }} s
    on s.store_id = u.store_id
