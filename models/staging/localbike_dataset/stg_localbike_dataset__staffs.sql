select 
    staff_id,
	first_name,
	last_name,
	email
from {{ source('localbike_dataset', 'staffs') }}