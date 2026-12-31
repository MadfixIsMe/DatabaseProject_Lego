select
    p.part_num,
    p.part_name,
    p.part_category_id,
    c.part_category_name
from {{ ref('stg_parts') }} p
left join {{ ref('stg_part_categories') }} c
    on c.part_category_id = p.part_category_id
