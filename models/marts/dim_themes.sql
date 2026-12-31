with recursive theme_tree as (

    select
        theme_id,
        theme_id as top_level_theme_id,
        0        as theme_depth
    from {{ ref('stg_themes') }}
    where parent_theme_id is null

    union all

    select
        t.theme_id,
        tt.top_level_theme_id,
        tt.theme_depth + 1
    from {{ ref('stg_themes') }} t
    join theme_tree tt
        on t.parent_theme_id = tt.theme_id
    where tt.theme_depth < 10

)

select
    t.theme_id,
    t.theme_name,
    t.parent_theme_id,
    parent.theme_name       as parent_theme_name,
    tt.theme_depth,
    tt.top_level_theme_id,
    root.theme_name         as top_level_theme_name
from {{ ref('stg_themes') }} t
left join {{ ref('stg_themes') }} parent
    on parent.theme_id = t.parent_theme_id
left join theme_tree tt
    on tt.theme_id = t.theme_id
left join {{ ref('stg_themes') }} root
    on root.theme_id = tt.top_level_theme_id
