select
    id::int    as part_category_id,
    trim(name) as part_category_name
from {{ source('bronze', 'part_categories') }}
