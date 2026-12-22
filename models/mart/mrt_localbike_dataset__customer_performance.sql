select
    -- Informations client
    customer_id,
    first_name,
    last_name,
    city,
    state,

    -- Indicateurs pour commerciaux .
    total_orders,
    total_sales,
    avg_basket,

    -- Historique des achats
    first_order_date,
    last_order_date,
    recency_days,

    -- Classement des clients selon les ventes et les commandes
    rank() over (order by total_sales desc) as customer_sales_rank,
    rank() over (order by total_orders desc) as customer_frequency_rank,

    -- Part du client dans le chiffre d'affaires total (%)
    round(100 * safe_divide(total_sales, sum(total_sales) over ()), 2)
        as customer_sales_share_pct,

    -- Statut du client selon son historique d'achat
    case
        when total_orders = 0 then 'No Purchase'
        else 'Purchasing Customer'
    end as customer_status

-- Récupération des données du modèle client précédent
from {{ ref('int_localbike_dataset__customer') }}
