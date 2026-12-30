select
    inventory_id::int as inventory_id,
    set_num,
    quantity::int     as quantity
from {{ source('bronze', 'inventory_sets') }}
