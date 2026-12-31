select
    color_id,
    color_name,
    rgb,
    is_transparent
from {{ ref('stg_colors') }}
