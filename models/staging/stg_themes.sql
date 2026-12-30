select
    id::int         as theme_id,
    trim(name)      as theme_name,
    parent_id::int  as parent_theme_id
from {{ source('bronze', 'themes') }}
