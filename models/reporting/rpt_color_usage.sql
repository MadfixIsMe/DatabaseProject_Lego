select
    c.color_id,
    c.color_name,
    c.rgb,
    c.is_transparent,
    count(distinct f.part_num)                                       as distinct_parts_count,
    count(distinct f.set_num)                                        as sets_count,
    coalesce(sum(case when not f.is_spare then f.quantity end), 0)   as total_quantity_non_spare
from {{ ref('dim_colors') }} c
left join {{ ref('fct_inventory_parts') }} f
    on f.color_id = c.color_id
group by 1, 2, 3, 4
