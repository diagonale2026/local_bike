select
    concat(cast(store_id as string),'_',cast(product_id as string)) as stock_id,
	store_id,
	product_id,
	quantity
from {{source('localbike_dataset','stocks')}}