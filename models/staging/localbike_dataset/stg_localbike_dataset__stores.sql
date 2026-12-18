select
    store_id,
	store_name,
	phone,
	email
from {{ source('localbike_dataset','stores')}}
