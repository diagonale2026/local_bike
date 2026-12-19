select 
    staff_id,
    store_id,
	first_name,
	last_name,
	email,
    phone,
    active,
    manager_id
from {{ source('localbike_dataset', 'staffs') }}