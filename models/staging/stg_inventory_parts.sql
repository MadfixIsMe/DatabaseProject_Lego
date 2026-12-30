select
    inventory_id::int       as inventory_id,
    part_num,
    color_id::int           as color_id,
    is_spare::boolean       as is_spare,
    sum(quantity::int)::int as quantity
from {{ source('bronze', 'inventory_parts') }}
group by 1, 2, 3, 4
