select 
    staff_id,
    store_id,
	first_name,
	last_name,
	email,
    phone,
    active,
    safe_cast(manager_id as int64) as manager_id
from {{ source('localbike_dataset', 'staffs') }}