select
    part_num,
    trim(name)       as part_name,
    part_cat_id::int as part_category_id
from {{ source('bronze', 'parts') }}
