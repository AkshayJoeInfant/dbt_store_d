with dedupeq as

(
select *,
row_number() over (partition by item_id order by updateDate desc) as dedupe
from 
{{ source('source', 'items') }}

)

select

item_id,name,category,updateDate

from 

dedupeq

where dedupe = 1 


