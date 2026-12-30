select
    id::int           as color_id,
    trim(name)        as color_name,
    upper(rgb)        as rgb,
    is_trans::boolean as is_transparent
from {{ source('bronze', 'colors') }}
