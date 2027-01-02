select
    f.part_num,
    p.part_name,
    p.part_category_name,
    count(distinct f.set_num)                                   as sets_count,
    count(distinct f.color_id)                                  as colors_count,
    sum(f.quantity)                                             as total_quantity,
    sum(case when not f.is_spare then f.quantity else 0 end)    as total_quantity_non_spare,
    bool_or(f.is_part_missing_in_catalog)                       as is_part_missing_in_catalog
from {{ ref('fct_inventory_parts') }} f
left join {{ ref('dim_parts') }} p
    on p.part_num = f.part_num
group by 1, 2, 3
