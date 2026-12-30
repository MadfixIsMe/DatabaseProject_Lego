select
    set_num,
    trim(name)      as set_name,
    year::int       as release_year,
    theme_id::int   as theme_id,
    num_parts::int  as num_parts
from {{ source('bronze', 'sets') }}
