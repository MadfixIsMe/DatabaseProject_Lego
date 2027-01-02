select
    t.theme_id,
    t.theme_name,
    t.parent_theme_name,
    t.top_level_theme_name,
    count(s.set_num)                        as sets_count,
    coalesce(sum(s.listed_num_parts), 0)    as total_listed_parts,
    round(avg(s.listed_num_parts), 1)       as avg_parts_per_set,
    min(s.release_year)                     as first_release_year,
    max(s.release_year)                     as last_release_year
from {{ ref('dim_themes') }} t
left join {{ ref('dim_sets') }} s
    on s.theme_id = t.theme_id
group by 1, 2, 3, 4
