select 
  order_id,
  customer_id,
  case  when order_status = 1 then 'pending'
      when order_status = 2 then 'processed'
      when order_status = 3 then 'shipped'
      when order_status = 4 then 'completed'
  end as order_status_label,
  order_date,
  required_date,
  safe_cast(shipped_date as date) as shipped_date,
  store_id,
  staff_id 
from {{ source('localbike_dataset', 'orders') }}