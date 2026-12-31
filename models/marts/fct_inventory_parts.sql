select
    ip.inventory_id,
    i.set_num,
    ip.part_num,
    ip.color_id,
    ip.is_spare,
    ip.quantity,
    (p.part_num is null) as is_part_missing_in_catalog
from {{ ref('stg_inventory_parts') }} ip
join {{ ref('stg_inventories') }} i
    on i.inventory_id = ip.inventory_id
left join {{ ref('stg_parts') }} p
    on p.part_num = ip.part_num
