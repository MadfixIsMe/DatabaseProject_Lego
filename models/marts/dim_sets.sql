select
    s.set_num,
    s.set_name,
    s.release_year,
    s.num_parts              as listed_num_parts,
    s.theme_id,
    t.theme_name,
    t.top_level_theme_id,
    t.top_level_theme_name,
    i.inventory_id
from {{ ref('stg_sets') }} s
left join {{ ref('dim_themes') }} t
    on t.theme_id = s.theme_id
left join {{ ref('stg_inventories') }} i
    on i.set_num = s.set_num
