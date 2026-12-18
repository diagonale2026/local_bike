select 
    concat(order_id, '_', item_id) as item_id,
    order_id,
    product_id,
    quantity,
    list_price,
    discount
from {{ source('localbike_dataset', 'order_items') }}
